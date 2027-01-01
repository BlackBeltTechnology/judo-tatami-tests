# AGENTS.md — `generator-engine/src/main/java/hu/blackbelt/judo/tatami/itests/generator/engine/model`

Bean classes of the test-model YAML: `TestModels` holds `Model` entries, each with `Actor` entries.

| File | Purpose |
| --- | --- |
| `Actor.java` | Lombok bean `Actor` with `name` and `testActor`. Nothing in this file validates the fields; `testActor` is a boxed `Boolean` that may be null. |
| `Model.java` | Lombok bean `Model` with `name`, `actors`, `playwrightTest` and `skipGitIgnore`. `skipGitIgnore` is read outside this file, by the generator-template .gitignore filter, which drops models where it is true. |
| `TestModels.java` | Reads the test-model YAML: `loadYamlURL(URL)` with Jackson YAML, `ACCEPT_EMPTY_ARRAY_AS_NULL_OBJECT` on. On `FileNotFoundException` it logs a warning and returns `null`; other `IOException`s become `IllegalArgumentException`. |
