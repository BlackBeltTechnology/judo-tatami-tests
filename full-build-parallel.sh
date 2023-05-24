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
mvnd $MVND_OPTS clean -DgenerateProject -DskipTestsDist -DskipApplicationModules -DskipModulesGeneration -DskipGeneratorCompile -DvalidateChecksum=false
#mvnd $MVND_OPTS clean -DskipKaraf -DskipModelModules -DskipTestsDist -DskipSchema -DskipDocker -DskipReact -DvalidateChecksum=false
#mvnd $MVND_OPTS clean -DskipModelModules -DskipApplicationModules -DvalidateChecksum=false

echo "Generate project source codes and make model project build..."
mvnd $MVND_OPTS install -DgenerateProject -DskipTestsDist -DskipApplicationModules -DskipModulesGeneration -DskipGeneratorCompile -DvalidateChecksum=false

echo "Clean application modules..."
mvnd $MVND_OPTS clean -DgenerateProject -DskipTestsDist -DskipApplicationModules -DskipModulesGeneration -DskipGeneratorCompile -DvalidateChecksum=false

echo "Execute backend and frontend model transformation and backend custom application compilation..."
mvnd $MVND_OPTS install -DskipKaraf -DskipModelModules -DskipTestsDist -DskipSchema -DskipDocker -DskipReact -DskipModulesGeneration -DskipGeneratorCompile -DvalidateChecksum=false

echo "Execute frontend flutter application compilation..."
mvnd $MVND_OPTS install -DskipModel -DskipKaraf -DskipModelModules -DskipTestsDist -DskipSchema -DskipDocker -DskipFrontendModel -DskipModulesGeneration -DskipGeneratorCompile -DvalidateChecksum=false

echo "Create aggregated karaf..."
mvnd $MVND_OPTS install -DskipModelModules -DskipApplicationModules -DskipModulesGeneration -DskipGeneratorCompile -DvalidateChecksum=false
