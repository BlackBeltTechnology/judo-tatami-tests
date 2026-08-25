# Drawer resize performance A/B (JNG-6416)

An A/B performance harness that measures how expensive a breakpoint crossing is in the
generated React frontend, so the **old** and **new** `judo-ui-react-template` drawer
logic can be compared on the same model with the same test.

## What changed upstream, and why it can be measured

`judo-ui-react-template` renders the navigation drawer in
`actor/src/layout/Drawer/index.tsx.hbs`. Which drawer state settles after a viewport
change is driven by `size` from `useLayoutHelper`
(`actor/src/utilities/layout-helper.tsx.hbs`), which is a set of MUI `useMediaQuery`
results.

**Before JNG-6416**, a resize `useEffect` encoded a partial 5×5 transition table as an
if/else chain over `(previous, current)` breakpoint string pairs. Unmatched pairs fell
through to "keep the previous `miniDrawer` value". Because `miniDrawer` carries two
different meanings — "the permanent drawer is collapsed to the mini rail" at md/lg/xl,
but "the temporary overlay drawer is closed" at xs — a value written under one meaning
could latch into a breakpoint that read it under the other. Four cells fell through;
`sm → xs` opened the overlay drawer and its backdrop with no user action, which could
strand the MUI `Modal` in an `exited` state and wedge the main thread.

**After JNG-6416**, the chain is replaced by a three-tier rule:

| tier | sizes | drawer default |
| --- | --- | --- |
| `compact` | xs, sm | always collapsed (at xs: overlay closed) |
| `medium` | md | collapsed, toggleable |
| `wide` | lg, xl | expanded, toggleable |

Within a tier the user's toggle stands; crossing a tier boundary re-applies the entered
tier's default. A separate render-time guard (`enteringMobile` / `temporaryDrawerOpen`,
from PR #593) handles the crossing render itself, because effects run after render.

Those are the two things this harness contrasts: the freeze/jank cost of the old chain
against the new tier rule.

## What is measured

The harness asserts **nothing** about the resulting layout. That is deliberate — it must
run unchanged against both templates, and the drawer carries no `data-testid`, so any
state assertion would couple the test to MUI DOM internals. It measures cost only.

Per viewport step, `helpers/ResizePerfHelper.ts` collects:

| metric | meaning |
| --- | --- |
| `settleMs` | viewport change → DOM mutation-free for 200 ms |
| `settled` | false if quiescence was never reached within 5 s — itself a finding |
| `maxPingGapMs` | longest gap in a 16 ms heartbeat. **The most direct freeze signal:** a wedged main thread cannot service the interval, so the gap balloons past its period |
| `maxFrameGapMs` | longest gap between animation frames |
| `droppedFrames` | frames overrunning the 60 fps budget by 1.5× |
| `totalBlockingMs` | Σ (`longtask`.duration − 50) |
| `longTasks` | count of `longtask` entries (> 50 ms) |
| `cls` | Σ non-input `layout-shift` values |

Every metric is lower-is-better, so a negative delta in the report is an improvement.

## The ladder

`shrinkThenGrow()` walks one width per MUI breakpoint band, down and back up — 9 steps,
so both crossing directions of every tier boundary are sampled:

```
xl 1920 → lg 1440 → md 1024 → sm 800 → xs 500 → sm → md → lg → xl
```

Each sample is tagged `shrink` or `grow`, and the report groups by
`<breakpoint> <direction>` so an asymmetric regression is visible.

## Layout

Just two files:

| path | role |
| --- | --- |
| `models/DebateTest/.../playwright/tests/DrawerResizePerf.spec.ts` | the whole measurement — walks the ladder, writes `perf-results/<arm>.json` |
| `compare-drawer-resize-perf.mjs` | diffs two result files into markdown |

The spec is **self-contained** — it imports nothing from `../helpers`. That is not
stylistic: the generated `models/DebateTest/.gitignore` (from
`generator-template/src/main/resources/models/model/gitignore.hbs`) ignores
`application/**/*` and un-ignores only `playwright/tests/**`, so a helper file beside it
would be untracked. `ApiHelper.ts` and `TableHelper.ts` are tracked only because they
predate that rule.

`DebateTest` is the harness model: it already has a Playwright job, needs no login
(`page.goto('')` on `DebateTest/Actor`), and its recursive tree content gives the resize
some real layout work to do.

## Running it

One command, against whatever build is currently deployed. Bring the backend up first —
nothing here starts it, since the deployment path is a versioned docker image:

```bash
./run-keycloak.sh
# then start the tatami-tests Karaf so that $APP_URL serves /DebateTest/Actor
```

Then measure:

```bash
cd models/DebateTest/application/e2e/debate_test__actor/playwright
PERF_ARM=old PERF_VERSION=1.0.0.20260515_121203_563d6ab2_develop \
  pnpm exec playwright test tests/DrawerResizePerf.spec.ts --reporter=list
```

Deploy the other template version, run it again with `PERF_ARM=new`, then diff:

```bash
node ../../../../../../compare-drawer-resize-perf.mjs \
  perf-results/old.json perf-results/new.json > perf-results/comparison.md
```

Results land in `perf-results/` (git-ignored via the root `.gitignore`).

Env vars: `PERF_ARM` (result file name, default `unlabelled`), `PERF_VERSION`
(provenance only), `PERF_ITERATIONS` (default 5), `PERF_OUT_DIR`, and `APP_URL` (read by
the generated `playwright.config.ts`).

### The two arms

| arm | version | drawer logic |
| --- | --- | --- |
| old | `1.0.0.20260515_121203_563d6ab2_develop` | 5×5 transition chain, no render guard |
| new | `1.0.0.20260819_140710_17dadd0d_develop` | `drawerTier()` + render guard |

Build a given arm's frontend by passing the version explicitly on the Maven CLI, e.g.
appending `-Djudo-ui-react-template-version=<version>` to the frontend phase of
`full-build-parallel.sh`.

## Gotcha: the version override must be explicit on both arms

`models/DebateTest/application/frontend-react/pom.xml` is generated by the upstream
judo-ui-generator and declares its **own** `judo-ui-react-template-version` property
(currently `1.0.0.20251006_125219_477cffe0_develop`). A property declared in a child POM
shadows the root POM's value, so the root `pom.xml` pin is *not* what the frontend build
picks up. A CLI `-Djudo-ui-react-template-version=…` beats both, so pass it explicitly on
**every** arm, including `new` — no arm may rely on a default.

## Interpreting a run

- `maxPingGapMs` spiking into the hundreds of ms, or `settled: false`, on the `sm`/`xs`
  steps of the `old` arm is the wedge JNG-6416 removed.
- Because `settleMs` includes the 200 ms quiescence window by construction, compare it
  between arms, not against zero.
- Five iterations is enough for a median but thin for a p95; raise `PERF_ITERATIONS`
  before drawing conclusions from the p95 columns.
