#!/bin/bash

INSTANCE_NAME=postgres-judo

# Test running instance is presented or doesn't
INSTANCE_RUNNING=$(docker ps | grep $INSTANCE_NAME | sed -e 's/^[[:space:]]*//')
INSTANCE_EXIST=$(docker ps -a | grep $INSTANCE_NAME | sed -e 's/^[[:space:]]*//')

if [ ! -z "$INSTANCE_RUNNING" ]; then
  echo -e "${YELLOW}Instance is running, stopping...${NC}"
  docker stop $INSTANCE_NAME
fi


if [ ! -z "$INSTANCE_EXIST" ]; then
  echo -e "${YELLOW}Instance exists, remove...${NC}"
  docker rm $INSTANCE_NAME
fi

# Creating new instance
docker run -d \
     --name $INSTANCE_NAME \
     -e PGDATA=/var/lib/postgresql/pgdata \
     -e POSTGRES_USER=judo \
     -e POSTGRES_PASSWORD=judo \
     -p 5432:5432 \
     postgres:14 \
     postgres -N 40

export JUDO_PLATFORM_RDBMS_DIALECT=postgresql

./run.sh $@
