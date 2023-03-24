#!/bin/bash
# mvn clean install -f docker/pom.xml
docker stop judo-tatami-tests
docker rm judo-tatami-tests
docker load --input ./docker/target/hu.blackbelt.judo.tatami.itests-1.0.0-SNAPSHOT_docker_image.tar
docker run --name judo-tatami-tests -d -p 8181:8181 hu.blackbelt.judo.tatami.itests
docker logs -f judo-tatami-tests
docker stop judo-tatami-tests
docker rm judo-tatami-tests
