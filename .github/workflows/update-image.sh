#!/bin/bash

set -e

export INSTANCE_NAME=$1
export VERSION=$2
export JUDO_TEST_SIGNER_SECRET=$3
export JUDO_TEST_APM_SECRET_TOKEN=$4
export AUTH_SERVER="https://auth.$INSTANCE_NAME.judo.technology/auth"

if ! tar tf /tmp/judo-$VERSION.tar &> /dev/null; then
  rm -rf /tmp/judo-$VERSION.tar
fi

# Download before the running instance is touched: a failed download stops the script (-f, set -e), the old one keeps running.
# The repository is readable without a login.
if [[ ! -f "/tmp/judo-$VERSION.tar" ]]; then
    curl -f --retry 3 https://nexus.judo.technology/repository/maven-judong-snapshots/hu/blackbelt/judo/tatami/itests/tatami-tests-docker/$VERSION/tatami-tests-docker-$VERSION-amd64.tar -o /tmp/judo-$VERSION.tar.part
    mv /tmp/judo-$VERSION.tar.part /tmp/judo-$VERSION.tar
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
        -v /opt/apm:/apm \
        -e "EXTRA_JAVA_OPTS=-Xms2048m -Xmx2048m -Dfile.encoding=UTF-8 -Dsun.jnu.encoding=UTF-8 -javaagent:/apm/elastic-apm-agent-1.46.0.jar" \
        -e JUDO_PLATFORM_KEYCLOAK_AUTH_SERVER_URL=$AUTH_SERVER \
        -e JUDO_PLATFORM_KEYCLOAK_DEFAULT_PASSWORD_POLICY=SAME_EMAIL \
        -e JUDO_PLATFORM_FILESTORE=filesystem \
        -e JUDO_PLATFORM_IDENTIFIER_SIGNER_SECRET=$JUDO_TEST_SIGNER_SECRET \
        -e ELASTIC_APM_SERVICE_NAME=judo-tatami-tests \
        -e ELASTIC_APM_SERVER_URL=https://apm.elk.elastic.judo.technology \
        -e ELASTIC_APM_SECRET_TOKEN=$JUDO_TEST_APM_SECRET_TOKEN \
        -e ELASTIC_APM_ENVIRONMENT=development \
        -e ELASTIC_APM_LOG_SENDING=true \
        -e ELASTIC_APM_APPLICATION_PACKAGES=hu.blackbelt \
        hu.blackbelt.judo.tatami.itests \
        --entrypoint "/tatami-tests/bin/karaf run clean"
