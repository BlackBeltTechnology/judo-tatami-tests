#!/bin/bash

mvn -T 1C clean install -DskipDist -DskipFrontend
mvn -T 1C install -DskipModel -DskipKaraf
mvn clean install -DskipModel -DskipFrontend -DskipModules

