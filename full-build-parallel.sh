#!/bin/bash

set -e

mvn -T 1C clean install -DgenerateProject -DskipKaraf -DskipApplicationModules

mvn -T 1C clean install -DskipKaraf -DskipModules -DskipKaraf -DskipSchema -DskipDocker -DskipFrontend
mvn -T 1C install -DskipModel -DskipKaraf -DskipModules -DskipKaraf -DskipSchema -DskipDocker

mvn -T 1C install -DskipKaraf -DskipModules -DskipKaraf -DskipSchema -DskipDocker
mvn clean install -DskipModules -DskipApplicationModules

