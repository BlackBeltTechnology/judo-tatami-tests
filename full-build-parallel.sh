#!/bin/bash

set -e

mvn -T 1C clean install -DskipFrontend -DskipKaraf
mvn -T 1C install -DskipModel -DskipKaraf
mvn clean install -DskipModel -DskipFrontend -DskipModules

