#!/bin/bash

KIND=$1

REPO=${REPO:-""}
IMAGE_GROUP=${IMAGE_GROUP:-"pai"}
IMAGE_NAME=${IMAGE_NAME:-"code-server"}
DOCKERFILE=${DOCKERFILE:-"Dockerfile.code-server"}
if [[ $KIND == "base" ]];then
    IMAGE_NAME=base
    DOCKERFILE=Dockerfile
fi

IMAGE=${REPO}/${IMAGE_GROUP}/${IMAGE_NAME}
if [[ -z $REPO ]];then
    IMAGE=${IMAGE_GROUP}/${IMAGE_NAME}
fi
CODE_SERVER_VERSION=4.16.1

# from nvidia/cuda
nvidia_cuda_versions=(
    "12.2.0-devel-ubuntu20.04"
    "11.8.0-devel-ubuntu20.04"
    "11.7.1-devel-ubuntu20.04"
    "11.6.2-devel-ubuntu20.04"
    "11.5.2-devel-ubuntu20.04"
    "11.4.3-devel-ubuntu20.04"
    "11.2.2-devel-ubuntu20.04"
    "11.1.1-devel-ubuntu20.04"
    "11.0.3-devel-ubuntu20.04"
)

# from nvidia/torch
nvidia_torch_versions=(
    "2.0.0-cuda11.7-cudnn8-devel"
    "1.13.1-cuda11.6-cudnn8-devel"
    "1.9.1-cuda11.1-cudnn8-devel"
)

# from ngc
ngc_torch_versions=(
    "23.06-py3"
    "22.12-py3"
    "22.06-py3"
)

[[ ! -d tmp ]] && mkdir tmp

build() {
    arr=$1
    from=$2
    prefix=$3
    for version in ${arr[*]};do
        echo "==========================================="
        echo "start build ${IMAGE}:${prefix}-${version}"
        docker build -f ${DOCKERFILE} . --build-arg "from=${from}:${version}" -t ${IMAGE}:${prefix}-${version}
    done
}

push() {
    arr=$1
    from=$2
    prefix=$3
    for version in ${arr[*]};do
        echo "==========================================="
        echo "start push ${IMAGE}:${prefix}-${version}"
        docker push ${IMAGE}:${prefix}-${version}
    done
}

show() {
    arr=$1
    from=$2
    prefix=$3
    for version in ${arr[*]};do
        echo ${IMAGE}:${prefix}-${version}
    done
}

download_conda() {
    [[ ! -f tmp/install.conda.sh ]] && \
    curl -L -o tmp/install.conda.sh https://repo.anaconda.com/archive/Anaconda3-2023.03-1-Linux-x86_64.sh
}

download_code_server() {
    [[ ! -f tmp/code_server.deb ]] && \
    curl -L -o tmp/code_server.deb https://github.com/coder/code-server/releases/download/v${CODE_SERVER_VERSION}/code-server_${CODE_SERVER_VERSION}_amd64.deb
}

download_conda
download_code_server

build "${nvidia_cuda_versions[*]}" nvidia/cuda cuda
build "${nvidia_torch_versions[*]}" pytorch/pytorch pytorch
build "${ngc_torch_versions[*]}" nvcr.io/nvidia/pytorch ngc-pytorch

push "${nvidia_cuda_versions[*]}" nvidia/cuda cuda
push "${nvidia_torch_versions[*]}" pytorch/pytorch pytorch
push "${ngc_torch_versions[*]}" nvcr.io/nvidia/pytorch ngc-pytorch

show "${nvidia_cuda_versions[*]}" nvidia/cuda cuda
show "${nvidia_torch_versions[*]}" pytorch/pytorch pytorch
show "${ngc_torch_versions[*]}" nvcr.io/nvidia/pytorch ngc-pytorch
