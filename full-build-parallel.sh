#!/bin/bash
set -e

echo "Generate project source codes and make model project build..."
mvnd -l target/build.log -Dmvnd.threads=4 -V -Dhttp.keepAlive=false -Dmaven.wagon.http.pool=false -Dmaven.wagon.httpconnectionManager.ttlSeconds=120 --no-transfer-progress -e clean install -DgenerateProject -DskipTestsDist -DskipApplicationModules -DforceClean

echo "Execute backend and frontend model transformation and backend custom application compilation..."
mvnd -l target/build.log -Dmvnd.threads=4 -V -Dhttp.keepAlive=false -Dmaven.wagon.http.pool=false -Dmaven.wagon.httpconnectionManager.ttlSeconds=120 --no-transfer-progress -e clean -DskipKaraf -DskipModelModules -DskipTestsDist -DskipSchema -DskipDocker -DskipReact
mvnd -l target/build.log -Dmvnd.threads=4 -V -Dhttp.keepAlive=false -Dmaven.wagon.http.pool=false -Dmaven.wagon.httpconnectionManager.ttlSeconds=120 --no-transfer-progress -e install -DskipKaraf -DskipModelModules -DskipTestsDist -DskipSchema -DskipDocker -DskipReact

echo "Execute frontend flutter application compilation..."
mvnd -l target/build.log -Dmvnd.threads=4 -V -Dhttp.keepAlive=false -Dmaven.wagon.http.pool=false -Dmaven.wagon.httpconnectionManager.ttlSeconds=120 --no-transfer-progress -e install -DskipModel -DskipKaraf -DskipModelModules -DskipTestsDist -DskipSchema -DskipDocker -DskipFrontendModel

echo "Create aggregated karaf..."
mvnd -l target/build.log -Dmvnd.threads=4 -V -Dhttp.keepAlive=false -Dmaven.wagon.http.pool=false -Dmaven.wagon.httpconnectionManager.ttlSeconds=120 --no-transfer-progress -e clean install -DskipModelModules -DskipApplicationModules
