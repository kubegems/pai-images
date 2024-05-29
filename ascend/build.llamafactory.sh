#!/bin/bash

REPO=${REPO:-"kubegems/"}

docker build --build-arg BASE_IMG=${REPO}ascend-base:ubuntu2004-py39-cann8 \
    -f Dockerfile.llamafactory -t ${REPO}ascend-llamafactory:ubuntu2004-py39-cann8 .
docker build --build-arg BASE_IMG=${repo}ascend-base:ubuntu2204-py39-cann8  \
    -f Dockerfile.llamafactory -t ${REPO}ascend-llamafactory:ubuntu2204-py39-cann8 .
docker build --build-arg BASE_IMG=${REPO}ascend-base:ubuntu2004-py38-cann8 \
    -f Dockerfile.llamafactory -t ${REPO}ascend-llamafactory:ubuntu2004-py38-cann8 .

# docker push ${REPO}ascend-llamafactory:ubuntu2004-py39-cann8
# docker push ${REPO}ascend-llamafactory:ubuntu2204-py39-cann8
# docker push ${REPO}ascend-llamafactory:ubuntu2004-py38-cann8
