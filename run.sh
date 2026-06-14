#!/bin/bash

mkdir -p data
mkdir -p local_data

build_generator() {
    docker build -t gen_img -f Dockerfile.generator .
}

run_generator() {
    docker run --rm -v "$(pwd)/data:/data" gen_img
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

build_reporter() {
    docker build -t rep_img -f Dockerfile.reporter .
}

run_reporter() {
    docker run --rm -v "$(pwd)/data:/data" rep_img
}

structure() {
    if command -v tree &>/dev/null; then
        tree
    else
        ls -R
    fi
}

clear_data() {
    rm -f data/*.csv data/*.html
    echo "data теперь пустая"
}

inside_generator() {
    docker run --rm -v "$(pwd)/data:/data" gen_img ls -la /data
}

inside_reporter() {
    docker run --rm -v "$(pwd)/data:/data" rep_img ls -la /data
}

case "$1" in
    build_generator) build_generator ;;
    run_generator)   run_generator ;;
    create_local_data) create_local_data ;;
    build_reporter)  build_reporter ;;
    run_reporter)    run_reporter ;;
    structure)       structure ;;
    clear_data)      clear_data ;;
    inside_generator) inside_generator ;;
    inside_reporter) inside_reporter ;;
    *)
        echo "Использование:
        $0 {build_generator|run_generator|create_local_data|build_reporter|
        run_reporter|structure|clear_data|inside_generator|inside_reporter}"
        exit 1
        ;;
esac