#!/bin/bash

# 修改
REPO=${REPO}

docker build --build-arg BASE_IMG=ascend-base:ubuntu2004-py39-cann8 \
    -f Dockerfile.llamafactory -t ${REPO}ascend-llamafactory:ubuntu2004-py39-cann8 .
docker build --build-arg BASE_IMG=ascend-base:ubuntu2204-py39-cann8  \
    -f Dockerfile.llamafactory -t ${REPO}ascend-llamafactory:ubuntu2204-py39-cann8 .
docker build --build-arg BASE_IMG=ascend-base:ubuntu2004-py38-cann8 \
    -f Dockerfile.llamafactory -t ${REPO}ascend-llamafactory:ubuntu2004-py38-cann8 .
