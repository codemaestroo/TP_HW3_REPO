#!/bin/bash

mkdir -p data
mkdir -p local_data

build_generator() {
    docker build -t gen_img -f Dockerfile.generator .
}

run_generator() {
    docker run --rm -v $(pwd)/data:/data gen_img
}

create_local_data() {
    cd local_data
    mkdir -p data
    cp ../generate.py .
    python generate.py
    mv data/data.csv .
    rm -rf data
    rm generate.py
    cd ..
}

build_reporter() { echo "не сделано"; }
run_reporter() { echo "не сделано"; }
structure() { echo "не сделано"; }
clear_data() { echo "не сделано"; }
inside_generator() { echo "не сделано"; }
inside_reporter() { echo "не сделано"; }

case "$1" in
    build_generator) build_generator ;;
    run_generator) run_generator ;;
    create_local_data) create_local_data ;;
    *) echo "чё-то не то набрал" ;;
esac