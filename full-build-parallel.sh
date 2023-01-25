#!/bin/bash

set -e

# Generate project source codes and make model project build
mvn -T 1C clean install -DgenerateProject -DskipTestsDist -DskipApplicationModules -DforceClean

# Execute backend and frontend model transformation and backend custom application compilation
mvn -T 1C clean install -DskipKaraf -DskipModelModules -DskipTestsDist -DskipKaraf -DskipSchema -DskipDocker -DskipFlutter -DskipReact

# Execute frontend flutter application compilation
mvn -T 1C install -DskipModel -DskipKaraf -DskipModelModules -DskipTestsDist -DskipKaraf -DskipSchema -DskipDocker -DskipFrontendModel

# Create aggregated karaf
mvn clean install -DskipModelModules -DskipApplicationModules

