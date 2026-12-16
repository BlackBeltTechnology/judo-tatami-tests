# Contributing to JUDO Tatami Tests

## Development Environment Setup

Make sure your environment meets the requirements in the parent project's [CONTRIBUTING guide](https://github.com/BlackBeltTechnology/judo-community/blob/develop/CONTRIBUTING.adoc):

- **Java 21** JDK (Zulu 21.0.4 recommended, managed via SDKMAN)
- **Maven** through the project wrapper `./mvnw` (no local Maven install needed)
- **mvnd** (the default Maven of the build scripts, via SDKMAN, `JUDO_MVN` unset; without it they fall back to `./mvnw` with a notice, `JUDO_MVN=mvnw` forces `./mvnw`)

## Code Structure

This project is a multi-module Maven project with profile-activated modules:

```mermaid
graph TD
    subgraph Generator["Generator (profile: generatorCompile)"]
        GE[generator-engine]
        GT[generator-template]
        GMP[generator-maven-plugin]
    end

    subgraph Models["Models (profile: models)"]
        M[models/]
    end

    subgraph Dist["Distribution (profile: dist)"]
        KF[karaf-features]
        KO[karaf-offline]
        DK[docker]
    end

    GMP --> GE
    GMP --> GT
    GMP -->|generates| M
    M --> KF --> KO --> DK
```

- **Generator modules** — code generation engine, Handlebars templates, and Maven plugin wrapper
- **Model modules** — 8 test domain models, each with backend and frontend application code
- **Distribution modules** — Karaf feature assembly, offline distribution, and Docker image

## Submitting an Issue

Before submitting, search the [issue tracker](https://github.com/BlackBeltTechnology/judo-tatami-tests/issues) — your problem may already be resolved.

To help us reproduce the issue, include:
- Output of `java -version` and `./mvnw -version`
- `pom.xml` or `.flattened-pom.xml` (when applicable)
- A minimal use-case that fails

File new issues via the [issue form](https://github.com/BlackBeltTechnology/judo-tatami-tests/issues/new/choose).

## Submitting a Pull Request

This project follows [GitHub's standard forking model](https://guides.github.com/activities/forking/). Fork the project and submit pull requests from your fork.

## Build Commands

```bash
# Run tests
./mvnw clean test

# Full build
./mvnw clean install

# Full parallel build (recommended)
./full-build-parallel.sh
```

See the [README](README.md) for the complete build switch reference.
