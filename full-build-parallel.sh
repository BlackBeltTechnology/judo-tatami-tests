#!/bin/bash
set -e

source "$HOME/.sdkman/bin/sdkman-init.sh"
sdk env install

# Maven runs through the project wrapper (./mvnw). The Maven daemon is opt-in: JUDO_MVN=mvnd ./full-build-parallel.sh
MVN=./mvnw
if [ "${JUDO_MVN:-}" = "mvnd" ]; then
    MVN=mvnd
fi

MVND_OPTS=$(cat << EOF
-Dmvnd.threads=4
-V
-Dhttp.keepAlive=false
-Dmaven.wagon.http.pool=false
-Dmaven.wagon.httpconnectionManager.ttlSeconds=120
--no-transfer-progress
--color always
--fail-fast
-e
EOF
)

if [ "$MVN" = "mvnd" ]; then
    echo "Stop mvnd..."
    "$MVN" --stop
fi

echo "Clean project..."
$MVN $MVND_OPTS clean -DvalidateChecksum=false -DskipApplicationBuild=true

echo "Generate project source codes..."
$MVN $MVND_OPTS compile -Dmodels=true -DmodelModules=true -DgenerateProject=true -DskipModels -DvalidateChecksum=false -DskipApplicationBuild=true -DgenerateApplication=true

echo "Make model project build (ESM2PSM)..."
$MVN $MVND_OPTS install -Dmodels=true -DmodelModules=true -DvalidateChecksum=false -DskipApplicationBuild=true

echo "Clean application modules..."
$MVN $MVND_OPTS clean -Dmodels=true -DmodelModules=true -DvalidateChecksum=false

echo "Execute backend and frontend model transformation and backend custom application compilation (ESM2UI, PSM2...)..."
$MVN $MVND_OPTS install -Dmodels=true -DapplicationModules=true -DskipSchema -DskipKaraf -DskipDocker -DskipReact=true -DvalidateChecksum=false

echo "Execute frontend application compilation..."
$MVN $MVND_OPTS install -Dmodels=true -DapplicationModules=true -DskipModel -DskipBackendModels -DskipKaraf -DskipSchema -DskipSchemaCli -DskipSchemaDocker -DskipDocker -DskipFrontendModel -DskipSDK -DvalidateChecksum=false

echo "Create aggregated karaf..."
$MVN $MVND_OPTS install -Ddist=true
