#!/bin/bash

# If you don't have gcloud cli, you can install it via: https://cloud.google.com/sdk/docs/install
# Once you've setit up, you'll need to authenticate at least for the first time via `gcloud auth login`

set -e

gcloud compute ssh --zone "europe-west3-c" "judo-tatami-test" --project "judo-ng"
