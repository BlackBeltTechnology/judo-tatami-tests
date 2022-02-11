#!/bin/bash

docker image prune -a -f
docker volume prune -f
docker container prune -f
