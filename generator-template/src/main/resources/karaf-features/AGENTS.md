# AGENTS.md — `generator-template/src/main/resources/karaf-features`

Maven POM template of the generated `tatami-tests-karaf-features` module, packaging `feature`.

| File | Purpose |
| --- | --- |
| `pom.xml.hbs` | Maven POM of `tatami-tests-karaf-features`, packaging `feature`. Filters `src/main/feature` and runs `karaf-maven-plugin`. Profile `verify-feature` verifies feature `tatami-tests-prototype` unless `skipFeatureVerification` is set. Per model, a `<name>-version` property is `${project.version}`. |
