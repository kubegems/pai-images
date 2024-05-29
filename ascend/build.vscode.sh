#!/bin/bash

REPO=${REPO:-"kubegems/"}

docker build --build-arg BASE_IMG=${REPO}ascend-base:ubuntu2004-py39-cann8 -f Dockerfile.vscode -t ${REPO}ascend-vscode:ubuntu2004-py39-cann8 .
docker build --build-arg BASE_IMG=${REPO}ascend-base:ubuntu2004-py38-cann8 -f Dockerfile.vscode -t ${REPO}ascend-vscode:ubuntu2004-py38-cann8 .
docker build --build-arg BASE_IMG=${REPO}ascend-base:ubuntu2204-py39-cann8 -f Dockerfile.vscode -t ${REPO}ascend-vscode:ubuntu2204-py39-cann8 .
