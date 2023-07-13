#!/bin/bash

INSTANCE_NAME=keycloak
KEYCLOAK_PORT=8080
keycloak_image=quay.io/keycloak/keycloak:21.1.0

# Test running instance is presented or doesn't
INSTANCE_RUNNING=$(docker ps | grep $INSTANCE_NAME | sed -e 's/^[[:space:]]*//')
INSTANCE_EXIST=$(docker ps -a | grep $INSTANCE_NAME | sed -e 's/^[[:space:]]*//')


if [ ! -z "$INSTANCE_RUNNING" ]; then
  echo "Instance is running, stopping..."
  docker stop $INSTANCE_NAME
fi


if [ ! -z "$INSTANCE_EXIST" ]; then
  echo "Instance exists, remove..."
  docker rm $INSTANCE_NAME
fi


if [ $(netstat -anv | grep LISTEN | grep -e "[:.]8080 "  | wc -l) -ge 1 ]; then
  echo "Port 8080 is already used"
  exit 1
fi


docker run -d \
          --name ${INSTANCE_NAME} \
          -e KEYCLOAK_ADMIN=admin \
          -e KEYCLOAK_ADMIN_PASSWORD=judo \
          -p $KEYCLOAK_PORT:$KEYCLOAK_PORT \
          -it $keycloak_image \
          start-dev --hostname-url https://auth.tatami-tests.judo.technology/auth --http-enabled true --hostname-strict-https false --hostname-strict false --http-port=$KEYCLOAK_PORT --http-relative-path /auth --proxy edge || exit
