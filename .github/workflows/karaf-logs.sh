#!/bin/bash

set -e

export INSTANCE_NAME=$1
export LOG_PATH=$2
export LOG_NAME=$3

# check docker instance
INSTANCE_RUNNING=$(docker ps | grep "$INSTANCE_NAME" | sed -e 's/^[[:space:]]*//')
INSTANCE_EXIST=$(docker ps -a | grep "$INSTANCE_NAME" | sed -e 's/^[[:space:]]*//')
if [ -z "$INSTANCE_RUNNING" ]; then
  echo "Instance is not running."
  exit 1
fi

if [ -z "$INSTANCE_EXIST" ]; then
  echo "Instance does not exist."
  exit 2
fi

mkdir -p "${LOG_PATH}"

#docker cp "$INSTANCE_NAME":/tatami-tests/data/log/karaf.log "${LOG_PATH}"/"${LOG_NAME}".log

# Copy logs from the instance
if docker logs "$INSTANCE_NAME" > "$LOG_PATH/$LOG_NAME.log"; then
  echo "Logs successfully saved to $LOG_PATH/$LOG_NAME.log"
else
  echo "Error: Failed to retrieve logs from instance '${INSTANCE_NAME}'."
  exit 4
fi
