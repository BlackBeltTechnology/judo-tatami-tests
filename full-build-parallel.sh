#!/bin/bash
set -e

# Runs from the repository root. Maven is mvnd by default (JUDO_MVN=mvnw selects ./mvnw, mvnd missing falls back to ./mvnw
# with a notice); JUDO_SDKMAN=0 skips sdkman. See toolchain-env.sh.
cd "$(dirname "${BASH_SOURCE[0]}")"
source ./toolchain-env.sh
validate_judo_mvn
setup_sdkman install
resolve_maven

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

if [ $MVN_IS_MVND -eq 1 ]; then
    echo "Stop mvnd..."
    "$MVN" --stop
fi

echo "Clean project..."
"$MVN" $MVND_OPTS clean -DvalidateChecksum=false -DskipApplicationBuild=true

echo "Generate project source codes..."
"$MVN" $MVND_OPTS compile -Dmodels=true -DmodelModules=true -DgenerateProject=true -DskipModels -DvalidateChecksum=false -DskipApplicationBuild=true -DgenerateApplication=true

echo "Make model project build (ESM2PSM)..."
"$MVN" $MVND_OPTS install -Dmodels=true -DmodelModules=true -DvalidateChecksum=false -DskipApplicationBuild=true

echo "Clean application modules..."
"$MVN" $MVND_OPTS clean -Dmodels=true -DmodelModules=true -DvalidateChecksum=false

echo "Execute backend and frontend model transformation and backend custom application compilation (ESM2UI, PSM2...)..."
"$MVN" $MVND_OPTS install -Dmodels=true -DapplicationModules=true -DskipSchema -DskipKaraf -DskipDocker -DskipReact=true -DvalidateChecksum=false

echo "Execute frontend application compilation..."
"$MVN" $MVND_OPTS install -Dmodels=true -DapplicationModules=true -DskipModel -DskipBackendModels -DskipKaraf -DskipSchema -DskipSchemaCli -DskipSchemaDocker -DskipDocker -DskipFrontendModel -DskipSDK -DvalidateChecksum=false

echo "Create aggregated karaf..."
"$MVN" $MVND_OPTS install -Ddist=true
