#!/usr/bin/env python3

from http.client import HTTPResponse
from time import sleep
from urllib.request import urlopen
import yaml

red_color = "\u001b[31m"
green_color = "\u001b[32m"
reset_color = "\u001b[0m"

tick_mark = f"{green_color}\u2713{reset_color}"
cross_mark = f"{red_color}\u292C{reset_color}"

tatami_url = "https://tatami-tests.judo.technology/"


def load_yml(_filename="test-models.yaml"):
    if _filename:
        with open(_filename, 'r') as stream:
            try:
                _results = yaml.load(stream, Loader=yaml.FullLoader)
                return _results
            except yaml.YAMLError as exc:
                print(exc)
                raise exc
    else:
        raise SystemExit(f"filename have to be defined")

def model_names() :
    data = load_yml()
    model_names = [model['name'] for model in data['models']]
    return model_names

def tatami_health_check():
    models = model_names()

    done = False
    try_count = 0
    delay_multiplier = 3
    max_try = 199
    loading_time = 10 * delay_multiplier
    in_progress = list(models)

    while not done and try_count < max_try:
        try_count += 1
        try_remaining = max_try - try_count


        print(f"starting karaf... {try_remaining}", flush=True)
        for _ in range(loading_time):
            sleep(0.1)

        count = 0
        in_progress_length = len(in_progress)

        for model in in_progress:
            try:
                model_response: HTTPResponse = \
                    urlopen(f"{tatami_url}/system/health?tags={model}", timeout=5)
                if model_response.status == 200 and model in model_response.read().decode('utf-8'):
                    in_progress.remove(model)
            except:
                pass
            count += 1

        print(in_progress)
        done = in_progress_length == 0

    if done:
        print(f"{tick_mark} karaf started.", flush=True)
    else:
        print(f"{cross_mark}{red_color} starting karaf failed.", flush=True)
        print(f"{reset_color}Model(s) couldn't be deployed in the given time.", flush=True)
        exit(-1)

tatami_health_check()
