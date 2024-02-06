#!/bin/bash

docker image prune -a -f
docker volume prune -f
docker container prune -f

# Remove files from the tmp folder that have not been accessed in at least two days
sudo find /tmp -type f -atime +2 -delete
