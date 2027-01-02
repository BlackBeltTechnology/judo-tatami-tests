# AGENTS.md — `generator-engine/src/main/java/hu/blackbelt/judo/tatami/itests/generator/engine`

Generator engine of the tatami test projects: runs the template descriptor per model and actor.

| File | Purpose |
| --- | --- |
| `TatamiTestModelGenerator.java` | Runs the template descriptor against `TestModels`: `execute`, `generateToDirectory`, `recalculateChecksumForDirectory`. Template work runs in `CompletableFuture`s. Non-actor branch passes shared `evaulationContext` to `evalToContextBuilder`, not the per-element `templateContext`. `generatorContext` defaults to `null` and is used without a check. |
| `TatamiTestsModelGeneratorParameter.java` | Lombok builder `tatamiTestsGeneratorParameter()` for `TatamiTestsModelGeneratorParameter`. `testModels`, `actorTypeTargetDirectoryResolver` and `targetDirectoryResolver` are `@NonNull`. `generatorContext` defaults to `null`; `validateChecksum` defaults to `false`. |
