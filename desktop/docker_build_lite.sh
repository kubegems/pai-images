#!/bin/bash
set -x 
UBUNTU_VERSION=`echo $1` 
BASE_IMAGE=ubuntu:22.04
DOCKER_TAG="${UBUNTU_VERSION}"

docker buildx build ubuntu-desktop --file ubuntu-desktop/${UBUNTU_VERSION}/Dockerfile.lite \
             --build-arg BASE_IMAGE=${BASE_IMAGE} \
             --tag registry.cn-hangzhou.aliyuncs.com/xiaoshiai/ubuntu-desktop:${DOCKER_TAG} \
             --tag docker.io/xiaoshiai/ubuntu-desktop:${DOCKER_TAG} \
             --platform linux/arm64,linux/amd64 \
	     --push
if [[ $? != 0 ]]; then 
    echo "Failed to build docker image 'ubuntu-desktop:${DOCKER_TAG}'"
    exit -3
fi

exit 0
