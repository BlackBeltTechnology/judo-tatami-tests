# AGENTS.md — `generator-maven-plugin/src/main/java/hu/blackbelt/judo/tatami/tests/generator/maven/plugin`

Maven Mojos of the tatami tests generator: `generate` runs the templates, `checksum` recalculates checksums.

| File | Purpose |
| --- | --- |
| `AbstractTatamiTestsProjectMojo.java` | Base Mojo: loads `testModels`, resolves `mvn:` artifacts via `getArtifact` and `getResolvedTemplateDirectory`, extracts archives via `iterateArchive`, `getFileFromArchive`, `extractArchive`. Bugs: both `IOException` catches call `fileFromArchive.getAbsolutePath()` while it is `null`. `setContextClassLoader` never restores the previous loader. Typo `does not existt.` |
| `TatamiTestsProjectCalculateChecksumMojo.java` | Mojo `checksum`, phase `GENERATE_RESOURCES`. Its `performExecutionOnEsmParameters` calls `recalculateChecksumForDirectory` and has no parameters of its own. |
| `TatamiTestsProjectGenerateMojo.java` | Mojo `generate`, phase `GENERATE_RESOURCES`. Parameters: `type` (required), `uris`, `helpers`, `templateParameters`, `contextAccessor`, `scanDependencies`, `validateChecksum`, `scanPackages`. `templateParameters` has no default; `extras.putAll(templateParameters)` throws NPE when unset. Unknown helper classes are logged and skipped. |
