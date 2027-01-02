# AGENTS.md — `generator-template/src/main/resources/github/workflows`

Handlebars templates of the GitHub Actions workflows of the generated tatami tests project. `compatibility-java21.yml` of the repository is not generated: it loops over `models/*/judo.sh`.

| File | Purpose |
| --- | --- |
| `build.yml.hbs` | GitHub Actions `Build project` workflow, JDK 25 in all jobs. Triggers on push to `develop` and on pull requests; jobs skip `dependabot[bot]`. Per model, job `build_model_<name>` deploys with `-Psign-artifacts,release-judong`; job `dist` builds karaf and creates tags. Last step dispatches `deploy-to-tatami-tests.yml` on `develop` with `runTest: 'yes'`; its title says `2E2`. |
| `playwright-e2e.yml.hbs` | GitHub Actions `Playwright E2E Tests` workflow, `workflow_dispatch` only, JDK 25. Hard-codes `APP_URL` as `tatami-tests.judo.technology`; job timeout 30 minutes. Builds the e2e module with `-pl e2e/<actor> -am`. Uploads reports only on failure (`if: failure()`). Its `ossrh` server reads `JUDONG_NEXUS_*` secrets. |
