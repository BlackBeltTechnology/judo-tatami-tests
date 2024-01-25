#!/usr/bin/env python3

from http.client import HTTPResponse
from os import environ
from shutil import get_terminal_size
from time import sleep
from urllib.request import urlopen
import yaml

red_color = "\u001b[31m"
green_color = "\u001b[32m"
reset_color = "\u001b[0m"

tick_mark = f"{green_color}\u2713{reset_color}"
cross_mark = f"{red_color}\u292C{reset_color}"

animation_index = 0
animation_symbols = [
    "|    |",
    "|=   |",
    "|==  |",
    "|=== |",
    "| ===|",
    "|  ==|",
    "|   =|",
    "|    |",
    "|    |",
    "|   =|",
    "|  ==|",
    "| ===|",
    "|=== |",
    "|==  |",
    "|=   |",
    "|    |",
]

tatami_url = "https://tatami-tests.judo.technology/"

try:
    _ = environ["CI"]
    ci = True
    environ["KARAF_DEBUG"] = "false"
except:
    ci = False

def clean_line():
    if not ci:
        line = ""
        for _ in range(get_terminal_size((100, 100)).columns):
            line += " "
        print(f"\r{line}\r", end="", flush=True)

def loading(loading_message: str):
    global animation_index
    print(f"{animation_symbols[animation_index]} {loading_message}\r", end="", flush=True)
    animation_index = (animation_index + 1) % len(animation_symbols)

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
    max_try = (420 if ci else 180) // delay_multiplier
    loading_time = 10 * delay_multiplier
    model_count = len(models)
    progress_bar = ""
    percentage = ""
    in_progress = list(models)

    while not done and try_count < max_try:
        try_count += 1
        try_remaining = max_try - try_count
        clean_line()
        if ci:
            print(f"starting karaf... {try_remaining}", flush=True)
        for _ in range(loading_time):
            if not ci:
                loading(f"starting karaf... {try_remaining} {progress_bar} {percentage}")
            sleep(0.1)

        clean_line()
        count = 0
        in_progress_length = len(in_progress)
        if not ci:
            loading("health check... 0%")
        for model in in_progress:
            try:
                model_response: HTTPResponse = \
                    urlopen(f"{tatami_url}/system/health?tags={model}", timeout=5)
                if model_response.status == 200 and model in model_response.read().decode('utf-8'):
                    in_progress.remove(model)
            except:
                pass
            count += 1
            if not ci:
                loading(f"health check... {round(count / in_progress_length * 100)}%")

        in_progress_length = len(in_progress)
        progress_bar = "["
        for _ in range(model_count - in_progress_length):
            progress_bar += "="
        for _ in range(in_progress_length):
            progress_bar += " "
        progress_bar += "]"
        percentage = f"{round((model_count - in_progress_length) / model_count * 100, 2)}%"
        print(in_progress)
        done = in_progress_length == 0

    clean_line()
    if done:
        print(f"{tick_mark} karaf started {progress_bar} {percentage}\n", flush=True)
    else:
        print(f"{cross_mark}{red_color} starting karaf failed {progress_bar} {percentage}", flush=True)
        print(f"{reset_color}Model(s) couldn't be deployed in the given time.\n", flush=True)
        exit(-1)

tatami_health_check()