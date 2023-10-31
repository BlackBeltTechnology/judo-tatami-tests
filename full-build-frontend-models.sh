#!/bin/bash
set -e

source "$HOME/.sdkman/bin/sdkman-init.sh"
sdk env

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
mvn clean -DvalidateChecksum=false

echo "Generate project source codes..."
mvn compile -Dmodels=true -DmodelModules=true -DgenerateProject=true -DskipModels -DvalidateChecksum=false

echo "Make model project build (ESM2PSM)..."
mvn install -Dmodels=true -DmodelModules=true -DvalidateChecksum=false

echo "Clean application modules..."
mvn clean -Dmodels=true -DmodelModules=true -DapplicationModules=true -DvalidateChecksum=false -DskipE2E

echo "Execute backend and frontend model transformation and backend custom application compilation (ESM2UI, PSM2...)..."
mvn install -Dmodels=true -DapplicationModules=true -DskipSchema -DskipKaraf -DskipDocker -DskipReact -DvalidateChecksum=false -DskipE2E
