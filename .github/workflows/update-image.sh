#!/bin/bash

set -e

export INSTANCE_NAME=$1
export VERSION=$2
export USER_NAME=$3
export USER_PASSWORD=$4
export JUDO_TEST_SIGNER_SECRET=$5
export AUTH_SERVER="https://auth.$INSTANCE_NAME.judo.technology/auth"

if ! tar tf /tmp/judo-$VERSION.tar &> /dev/null; then
  rm -rf /tmp/judo-$VERSION.tar
fi

if [[ ! -f "/tmp/judo-$VERSION.tar" ]]; then
    curl -u $USER_NAME:$USER_PASSWORD https://nexus.judo.technology/repository/maven-judong-snapshots/hu/blackbelt/judo/tatami/itests/tatami-tests-docker/$VERSION/tatami-tests-docker-$VERSION-amd64.tar -o /tmp/judo-$VERSION.tar
fi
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
docker load --input /tmp/judo-$VERSION.tar
docker run --restart=always \
        -d --name $INSTANCE_NAME \
        -p 8181:8181 \
        -e JUDO_PLATFORM_KEYCLOAK_AUTH_SERVER_URL=$AUTH_SERVER \
        -e JUDO_PLATFORM_KEYCLOAK_DEFAULT_PASSWORD_POLICY=SAME_EMAIL \
        -e JUDO_PLATFORM_FILESTORE=filesystem \
        -e JUDO_PLATFORM_IDENTIFIER_SIGNER_SECRET=$JUDO_TEST_SIGNER_SECRET \
        hu.blackbelt.judo.tatami.itests \
        --entrypoint "/tatami-tests/bin/karaf run clean"
