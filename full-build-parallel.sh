#!/bin/bash
set -e

source "$HOME/.sdkman/bin/sdkman-init.sh"
sdk env install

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

echo "Stop mvnd..."
mvnd --stop

echo "Clean project..."
mvnd $MVND_OPTS clean -DvalidateChecksum=false -DskipApplicationBuild=true

echo "Generate project source codes..."
mvnd $MVND_OPTS compile -Dmodels=true -DmodelModules=true -DgenerateProject=true -DskipModels -DvalidateChecksum=false -DskipApplicationBuild=true -DgenerateApplication=true

echo "Make model project build (ESM2PSM)..."
mvnd $MVND_OPTS install -Dmodels=true -DmodelModules=true -DvalidateChecksum=false -DskipApplicationBuild=true

echo "Clean application modules..."
mvnd $MVND_OPTS clean -Dmodels=true -DmodelModules=true -DvalidateChecksum=false

echo "Execute backend and frontend model transformation and backend custom application compilation (ESM2UI, PSM2...)..."
mvnd $MVND_OPTS install -Dmodels=true -DapplicationModules=true -DskipSchema -DskipKaraf -DskipDocker -DskipReact=true -DvalidateChecksum=false

echo "Execute frontend application compilation..."
mvnd $MVND_OPTS install -Dmodels=true -DapplicationModules=true -DskipModel -DskipBackendModels -DskipKaraf -DskipSchema -DskipSchemaCli -DskipSchemaDocker -DskipDocker -DskipFrontendModel -DskipSDK -DvalidateChecksum=false

echo "Create aggregated karaf..."
mvnd $MVND_OPTS install -Ddist=true
