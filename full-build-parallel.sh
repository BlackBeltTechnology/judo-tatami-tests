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

mvnd $MVND_OPTS clean -DgenerateProject -DskipTestsDist -DskipApplicationModules -DvalidateChecksum=false
#mvnd $MVND_OPTS clean -DskipKaraf -DskipModelModules -DskipTestsDist -DskipSchema -DskipDocker -DskipReact -DvalidateChecksum=false
#mvnd $MVND_OPTS clean -DskipModelModules -DskipApplicationModules -DvalidateChecksum=false

[ -d target ] || mkdir target


echo "Generate project source codes and make model project build..."
mvnd -l target/generate.log $MVND_OPTS install -DgenerateProject -DskipTestsDist -DskipApplicationModules -DvalidateChecksum=false

echo "Execute backend and frontend model transformation and backend custom application compilation..."
mvnd -l target/transformation.log $MVND_OPTS install -DskipKaraf -DskipModelModules -DskipTestsDist -DskipSchema -DskipDocker -DskipReact -DvalidateChecksum=false

echo "Execute frontend flutter application compilation..."
mvnd -l target/build.log $MVND_OPTS install -DskipModel -DskipKaraf -DskipModelModules -DskipTestsDist -DskipSchema -DskipDocker -DskipFrontendModel -DvalidateChecksum=false

echo "Create aggregated karaf..."
mvnd -l target/karaf.log $MVND_OPTS install -DskipModelModules -DskipApplicationModules -DvalidateChecksum=false
