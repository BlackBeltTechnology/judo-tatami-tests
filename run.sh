#!/bin/bash

set -e

export EXTRA_JAVA_OPTS="-Dfile.encoding=UTF-8"

export JUDO_PLATFORM_FILESTORE=filesystem
export JUDO_PLATFORM_RDBMS_DIALECT=hsqldb
export JUDO_PLATFORM_IDENTIFIER_SIGNER_SECRET=tJ0lt0h9X2WvVydp4SoDIahBdBcctMxlTn6UJ1xTbQYltBF//qPLmyZPU6X02ETnsP/X7G3IDhGttNXISwyi1uJk5haBj3MI88baDxckmOKpAd6Fy93KSZJgPoGuICD0bPYKeXMSSqEKypt4NkY0NiNL2aLVwL3UDCWHsWQsCfk=
export JUDO_PLATFORM_KEYCLOAK_DEFAULT_PASSWORD_POLICY=SAME_EMAIL
export JUDO_PLATFORM_LOG_SMTP_SERVER=true

export JUDO_PLATFORM_HIKARI_CONNECTION_TIMEOUT=120000
export JUDO_PLATFORM_NARAYANA_DEFAULT_TIMEOUT=120000

#export JUDO_PLATFORM_CXF_LOGGING_ENABLED=true
#export JUDO_PLATFORM_CXF_METRICS_ENABLED=true
#export JUDO_PLATFORM_METRICS_RETURNED=true
export JUDO_PLATFORM_KEYCLOAK_AUTH_SERVER_URL=http://localhost:40000/auth
export JUDO_PLATFORM_MANAGED_DATASOURCE_FACTORY=none
export JUDO_PLATFORM_RDBMS_DB_POOL=hikari
#export JUDO_STARTUP_FEATURE=judo-platform-default
#export JUDO_PLATFORM_MODEL_PIPELINE=all-in-bundle


EXTRA_ARGS=

CURR_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
MAVEN_VERSION=$(./mvnw org.apache.maven.plugins:maven-help-plugin:3.2.0:evaluate -DskipModelModules=true -DskipApplicationModules=true -Dexpression=project.version -q -DforceStdout);

LOCAL_MODELS=
JUDO_STARTUP_FEATURE=
EXTRA_BUILD_ARGS=
IGNORE_MODEL_BUILD="false"

CURRENT_COMMIT_ID="$(git rev-parse HEAD)"
LAST_CI_VERSION="$(git show-ref --tags -d | grep ^${CURRENT_COMMIT_ID} | sed -e 's,.* refs/tags/,,' -e 's/\^{}//' | grep ^v | cut -c 2-)"

VERSION_NUMBER=$LAST_CI_VERSION

function parse() {
    for arg in "$@"; do # transform long options to short ones
        shift
        case "$arg" in
            "--model") set -- "$@" "-m" ;;
            "--version") set -- "$@" "-v" ;;
            "--ignore-model-build") set -- "$@" "-v" ;;
            "--extra-arg") set -- "$@" "-a" ;;
            *) set -- "$@" "$arg"
        esac
    done

    while getopts "m:v:ia:" optname
    do
        case "$optname" in
            "m") modelName=${OPTARG}
              LOCAL_MODELS="$LOCAL_MODELS $modelName"
              ;;
            "v") VERSION_NUMBER=${OPTARG}
              echo "Version: $VERSION_NUMBER"
              ;;
            "i") IGNORE_MODEL_BUILD="true"
              echo "Ignore model build"
              ;;
            "a") extraArg=${OPTARG}
              EXTRA_BUILD_ARGS="$EXTRA_BUILD_ARGS $extraArg"
              ;;
        esac
    done
    shift "$((OPTIND-1))" # shift out all the already processed options
}

parse "$@"

if [[ $VERSION_NUMBER == "latest_ci" ]]; then
   VERSION_NUMBER=$LAST_CI_VERSION
fi
if [[ $VERSION_NUMBER == "snapshot" ]]; then
   VERSION_NUMBER=$MAVEN_VERSION
fi

(kill -9 $(ps aux | grep 'org.apache.karaf.main.Main' | grep -v grep | awk '{print $2}') || echo "Process is not running")

for modelName in $LOCAL_MODELS
do
    echo "Processing Model: $modelName"
    EXTRA_ARGS="$EXTRA_ARGS -D${modelName}-version=${MAVEN_VERSION}"

    MAVEN_ARGS=
    for arg in $EXTRA_BUILD_ARGS
    do
        echo "Extra arg: ${arg}"
        MAVEN_ARGS="$MAVEN_ARGS -D${arg}"
    done

    if [ ! -z $JUDO_STARTUP_FEATURE ]; then
      JUDO_STARTUP_FEATURE="$JUDO_STARTUP_FEATURE,"
    fi
    JUDO_STARTUP_FEATURE="${JUDO_STARTUP_FEATURE}tatami-tests-${modelName}"
    if [ "$IGNORE_MODEL_BUILD" = "false" ]; then
      ./mvnw clean install $MAVEN_ARGS -f $modelName/pom.xml -DgenerateProject
      ./mvnw clean install $MAVEN_ARGS -f $modelName/application/pom.xml -DskipDocker -DskipKaraf -DskipSchema
    else
      echo "Ignore build of: $modelName"
    fi
done
./mvnw clean install -rf :tatami-tests-karaf-features -DskipModelModules=true -DskipApplicationModules=true -DskipDocker -Drevision=$VERSION_NUMBER $EXTRA_ARGS

echo "Features: $JUDO_STARTUP_FEATURE"

export JUDO_STARTUP_FEATURE=$JUDO_STARTUP_FEATURE

env

KARAF_DIR=$CURR_DIR/.karaf

rm -rf $KARAF_DIR && \
mkdir $KARAF_DIR && \
cd $KARAF_DIR && \
tar xvvzf $CURR_DIR/karaf-offline/target/tatami-tests-karaf-offline-${VERSION_NUMBER}.tar.gz && \
mv $KARAF_DIR/tatami-tests-karaf-offline-${VERSION_NUMBER}/* $KARAF_DIR/ || exit $?

export KARAF_DEBUG=true
export JAVA_OPTS="-Xms1024m -Xmx1024m -Dfile.encoding=UTF-8 -Dsun.jnu.encoding=UTF-8 -DdisableJudoAnsiColors=true -DjudoApplicationBannerEnabled=false"
$KARAF_DIR/bin/karaf run clean debug
