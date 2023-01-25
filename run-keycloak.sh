#!/bin/bash

INSTANCE_NAME=keycloak-tatami-tests
KEYCLOAK_PORT=30000
KEYCLOAK_TIMEOUT_LIMIT=120 # sec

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


if [ $(netstat -anv | grep LISTEN | grep -e "[:.]$KEYCLOAK_PORT "  | wc -l) -ge 1 ]; then
  echo "Port $KEYCLOAK_PORT is already used"
  exit 1
fi

architecture=$( arch )
echo "Architecture detected: $architecture"
if [ $architecture == "arm64" ]; then
  keycloak_image="wizzn/keycloak:14"
elif [ $architecture == "x86_64" -o $architecture == "i386" ]; then
  keycloak_image="quay.io/keycloak/keycloak:16.1.1"
else
  echo "Cannot determine which keycloak image to use for current architecture" 
  exit 1
fi
echo "Using $keycloak_image"

docker run -d \
     --name ${INSTANCE_NAME} \
     -e KEYCLOAK_USER=admin \
     -e KEYCLOAK_PASSWORD=judo \
     -p $KEYCLOAK_PORT:$KEYCLOAK_PORT \
     -it $keycloak_image \
     -b 0.0.0.0 \
     -Djboss.http.port=$KEYCLOAK_PORT \
     -Dkeycloak.profile.feature.upload_scripts=enabled 


until curl -f -v "http://localhost:${KEYCLOAK_PORT}/auth/realms/master" >/dev/null 2>/dev/null
do
    KEYCLOAK_TIMEOUT_LIMIT=$(($KEYCLOAK_TIMEOUT_LIMIT - 1))
    if [ $KEYCLOAK_TIMEOUT_LIMIT -eq 0 ]
    then
        echo "Starting keycloak timed out."
        exit 1
    fi
    # wait a bit
    echo -n "."
    sleep 1
done

echo ""
