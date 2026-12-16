# `generator-template/src/main/java/hu/blackbelt/judo/tatami/itests/template` — template helpers

| File | Purpose |
|---|---|
| `ModelHelper.java` | `@TemplateHelper` static helpers: `string`, `pathName`, `urlName`, `envName`, `generateGitIgnore`. Also `toolchain*()` no-arg defaults (`toolchainMavenVersion`, `toolchainMavenRepoUrl`, `toolchainNodeVersion`, `toolchainPnpmVersion`, `toolchainFrontendPluginVersion`, `toolchainSdkmanJava`, `toolchainSdkmanMvnd`) rendered by the wrapper templates. Defaults are DUPLICATED from the ESM template `StoredVariableHelper` `DEFAULT_*`; `ToolchainContractTest` fails on drift. See change: project-local-toolchain. |
| `StoredVariableHelper.java` | ThreadLocal context carrier (`@ContextAccessor`) and module-generation flag accessors. |
