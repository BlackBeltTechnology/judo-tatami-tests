#!/bin/bash
set -e

echo "Running script in: $1"
cd $1

echo "Clean project..."
mvn clean -DvalidateChecksum=false

echo "Generate project source codes..."
mvn compile -Dmodels=true -DmodelModules=true -DgenerateProject=true -DskipModels -DvalidateChecksum=false

echo "Make model project build (ESM2PSM)..."
mvn install -Dmodels=true -DmodelModules=true -DvalidateChecksum=false

echo "Clean application modules..."
mvn clean -Dmodels=true -DmodelModules=true -DapplicationModules=true -DvalidateChecksum=false

echo "Execute backend and frontend model transformation and backend custom application compilation (ESM2UI, PSM2...)..."
mvn install -Dmodels=true -DapplicationModules=true -DskipSchema -DskipKaraf -DskipDocker -DskipReact -DvalidateChecksum=false
