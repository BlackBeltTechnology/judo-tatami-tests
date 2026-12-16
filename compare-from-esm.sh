#!/bin/bash

# Maven runs through this repository's wrapper, whatever the current directory is
MVN="$(cd "$(dirname "$0")" && pwd)/mvnw"

"$MVN" clean install -f ../../models/judo-meta-esm -DskipTests=true
"$MVN" clean install -f ../../models/judo-meta-ui -DskipTests=true

"$MVN" clean install -f ../judo-tatami -DskipTests=true -Djudo-meta-esm-version=1.1.0-SNAPSHOT
"$MVN" clean install -f ../judo-services -DskipTests=true -Djudo-meta-esm-version=1.1.0-SNAPSHOT -Djudo-tatami-version=1.1.0-SNAPSHOT
"$MVN" clean install -f ../judo-platform -DskipTests=true -Djudo-meta-esm-version=1.1.0-SNAPSHOT -Djudo-tatami-version=1.1.0-SNAPSHOT -Djudo-services-version=1.1.0-SNAPSHOT
"$MVN" clean install -f ../judo-tatami-client -DskipFrontendCompile=true -DskipTests=true -Djudo-meta-esm-version=1.1.0-SNAPSHOT -Djudo-meta-ui-version=1.0.0-SNAPSHOT -Djudo-tatami-version=1.1.0-SNAPSHOT

./run.sh -m $1 -a judo-platform-version=2.0.1-SNAPSHOT -a judo-tatami-version=1.1.0-SNAPSHOT -a judo-tatami-client-version=1.1.0-SNAPSHOT
