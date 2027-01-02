# AGENTS.md — `generator-template/src/main/resources/karaf-features/src/main/feature`

Karaf feature descriptor template, filtered by the POM of the parent directory at build time.

| File | Purpose |
| --- | --- |
| `feature.xml.hbs` | Karaf `features` descriptor `tatami-tests-${project.version}`. Repositories point to judo-platform karaf feature XMLs. Feature `tatami-tests-prototype` has `install="false"`. Per model, `tatami-tests-<name>` lists `application-model` twice, the second with `/jar/script2operation`, plus rest, sdk, internal, app and one frontend bundle per actor. Feature `tatami-tests-all` lists every model feature. |
