# CI/CD Flow — Development Version and Branch Handling

This document describes the branching strategy, versioning policy, and GitHub Actions workflow orchestration for the JUDO Tatami Tests project.

## Branching Strategy

The project follows a **GitFlow**-based branching model:

```mermaid
gitGraph
    commit id: "initial"
    branch develop
    checkout develop
    commit id: "dev work"
    branch feature/JNG-1
    commit id: "feature 1"
    checkout develop
    merge feature/JNG-1
    branch feature/JNG-2
    commit id: "feature 2"
    checkout develop
    merge feature/JNG-2
    branch release/1.0-beta1
    commit id: "release prep"
    branch bugfix/JNG-4
    commit id: "bugfix"
    checkout release/1.0-beta1
    merge bugfix/JNG-4
    checkout master
    merge release/1.0-beta1 id: "v1.0-beta1"
    checkout develop
    merge release/1.0-beta1
```

| Branch Pattern | Base | Purpose |
|---------------|------|---------|
| `develop` | — | Latest development sources of the active version |
| `feature/JNG-<number>_<summary>` | `develop` | New features for the active version |
| `release/<version>` (e.g. `1.0-beta1`) | `develop` | Release stabilization; the `release/` prefix is reserved for CI |
| `bugfix/JNG-<number>_<summary>` | release branch | Fixes applied during release testing, before merging to master |
| `support/JNG-<number>_<summary>` | release branch | Minor updates to a previous release |
| `hotfix/JNG-<number>_<summary>` | `master` | Critical fixes applied to both release and master |
| `master` | — | Latest released sources |

## Version Numbers

Versions follow **semantic versioning** with these rules:

- **Feature branches**: do not change the version number
- **Release branch creation**: increment the 2nd number on `develop`
- **Bugfix branches**: do not change the version (applied on release branches before merging to master)
- **Support branches**: increment the 3rd number when started (merged back to release branch on update)
- **Hotfix branches**: increment the 3rd number when started (applied to both release and master)

## GitHub Actions Workflows

The CI/CD system uses 13 interconnected workflows. Here is how they relate to each other:

```mermaid
flowchart TD
    Push["Push to develop"] --> Build[build.yml]
    PR["PR to develop/master/release"] --> Build
    Build --> Tag["Create tag v<version>"]
    Build -->|develop| Release_Notes["Create GitHub\nprerelease"]
    Build -->|release/*| MergeTag["Create tag\nmerge-pr/<version>"]

    MergeTag --> MergePR[merge-pr-tagged.yml]
    MergePR -->|"major.minor.qualifier"| MergeMaster["Merge PR\nto master"]
    MergePR -->|"other format"| SquashDevelop["Squash PR\nto develop"]
    MergeMaster --> CreateRelease[create-release-on-master.yml]
    SquashDevelop --> Build

    ManualRelease["Manual trigger"] --> ReleaseWF[release.yml]
    ReleaseWF --> ReleasePR["PR to master\nwith release version"]
    ReleaseWF --> BumpPR["PR to develop\nwith next version"]
    ReleasePR --> Build
    BumpPR --> Build

    ManualBump["Manual trigger"] --> BumpVersion[bump-version.yml]
    BumpVersion --> IncrementPR["PR to develop\nincrement/v*"]
    IncrementPR --> Build

    ManualDeploy["Manual trigger"] --> Deploy[deploy-to-tatami-tests.yml]
    Deploy -->|optional| Playwright[playwright-e2e.yml]
    Playwright --> Discord["Discord\nNotifications"]
```

### Workflow Details

#### build.yml — Main Build Pipeline

**Triggers:** push to `develop`, PRs to `develop`/`master`/`increment/*`/`release/*`, manual dispatch

Runs on JDK 25, like every workflow except `compatibility-java21.yml`. The code is compiled with `--release 21`.

**Version calculation:**
- For `master` or `release/*`: version from `pom.xml` without `-SNAPSHOT`
- For `develop` or `increment/*`: `major.minor.qualifier.date_commitId_branchName`

**Steps:** build → deploy to Nexus → create git tag `v<version>` → (on release branches) create `merge-pr/<version>` tag → (on develop) create GitHub prerelease with changelog

#### merge-pr-tagged.yml — Automated PR Merging

**Trigger:** push of `merge-pr/*` tag

Checks the version format:
- **Semantic version** (`major.minor.qualifier`) → merge PR to `master` → triggers `create-release-on-master.yml`
- **Other format** → squash PR to `develop` → triggers `build.yml`

Cleans up by deleting the `merge-pr/<version>` tag.

#### create-release-on-master.yml — Release Publication

**Trigger:** push to `master`

Builds a changelog and creates a GitHub release marked as "latest".

#### release.yml — Release Orchestration

**Trigger:** manual dispatch with optional version input

1. Calculates release version (from input or pom.xml)
2. Creates a PR to `master` with the release version
3. Creates a PR to `develop` with the next incremented version

#### playwright-e2e.yml — End-to-End Tests

**Trigger:** manual dispatch (also invoked by deploy workflow)

Runs Playwright tests for each model that has `playwrightTest: true` in `test-models.yaml`. Each test-enabled actor gets its own parallel job. Sends Discord notifications on success or failure.

#### deploy-to-tatami-tests.yml — Deployment

**Trigger:** manual dispatch with version and test-run inputs

Deploys a specific version to the tatami-tests server via SSH, runs health checks, and optionally triggers the Playwright E2E workflow.

#### Other Workflows

| Workflow | Purpose |
|----------|---------|
| `compatibility-java21.yml` | On push to `develop`, PRs and manually: runs `verify` for every model on JDK 21, never deploys |
| `bump-version.yml` | Manual version increment, creates PR to `develop` on `increment/v*` branch |
| `create-release-tagged.yml` | Creates release notes from `create-release/*` tags |
| `delete-old-draft-releases.yml` | Cleans up draft releases older than 30 days |
| `import-tatami-tests-log.yml` | Downloads Karaf logs from the test server via SSH |
| `clean-up-tatami-tests.yml` | Daily scheduled cleanup of test environment |
| `jira-description-to-pr.yml` | Enforces JNG issue key in PR titles, syncs JIRA descriptions |
| `sync-labels.yml` | Synchronizes GitHub labels from `.github/labels.yml` |

## Development Rules

> **Important:** There is no commit without a ticket number. Every pull request and commit must include a `JNG-xxx` reference.

For issue tracking, the project uses [JIRA](https://blackbelt.atlassian.net/jira/dashboards).
