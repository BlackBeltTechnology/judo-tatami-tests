#!/bin/bash
set -e

echo "Running script in: $1"
cd $1
# the model project carries its own Maven wrapper (generated root toolchain)

echo "Clean project..."
./mvnw clean -DvalidateChecksum=false

echo "Generate project source codes..."
./mvnw compile -Dmodels=true -DmodelModules=true -DgenerateProject=true -DskipModels -DvalidateChecksum=false

echo "Make model project build (ESM2PSM)..."
./mvnw install -Dmodels=true -DmodelModules=true -DvalidateChecksum=false

echo "Clean application modules..."
./mvnw clean -Dmodels=true -DmodelModules=true -DapplicationModules=true -DvalidateChecksum=false

echo "Execute backend and frontend model transformation and backend custom application compilation (ESM2UI, PSM2...)..."
./mvnw install -Dmodels=true -DapplicationModules=true -DskipSchema -DskipKaraf -DskipDocker -DskipReact -DvalidateChecksum=false
