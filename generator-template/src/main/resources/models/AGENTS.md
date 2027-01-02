# AGENTS.md — `generator-template/src/main/resources/models`

Parent POM template for the generated model modules.

| File | Purpose |
| --- | --- |
| `pom.xml.hbs` | Parent POM `hu.blackbelt.judo.tatami.itests.models`, packaging `pom`. Profiles `model-modules` and `application-modules` activate on `modelModules` and `applicationModules` and list one module per model; the application module is `<name>/application`. |
