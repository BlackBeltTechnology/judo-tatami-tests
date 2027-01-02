# AGENTS.md — `generator-template/src/main/resources`

Generator descriptor `tatami-tests.yaml` and the header partial shared by the template files.

| File | Purpose |
| --- | --- |
| `fragment.header.hbs` | Partial `{{> fragment.header.hbs }}`, included by the XML templates. Renders a banner with factory expression, path expression, template name and the `isDebugPrint` flag. |
| `tatami-tests.yaml` | Generator descriptor: one `templates` entry per output file with `name`, `pathExpression`, `templateName`, `factoryExpression`, `actorTypeBased`. Maps the POMs, feature XML, workflows, and per model `mvnw`, `pnpmw`, `judo.sh`, `judo.properties`, `judo-karaf.env`. Sets `permission: rwxrwx---` on `mvnw`, `pnpmw`, `judo.sh`. |
