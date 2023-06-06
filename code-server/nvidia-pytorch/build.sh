#!/bin/bash

REPO=harbor.cloudminds.com/pai/code-server

TORCH_BASE_IMAGES=(
    "pytorch/pytorch:2.0.0-cuda11.7-cudnn8-devel"
    "pytorch/pytorch:1.13.1-cuda11.6-cudnn8-devel"
    "pytorch/pytorch:1.9.1-cuda11.1-cudnn8-devel"
)

for TORCH_BASE_IMAGE in ${TORCH_BASE_IMAGES[@]};do
    TAG=pytorch-`echo $TORCH_BASE_IMAGE|sed -E "s/^.+://"`
    docker build -f Dockerfile.pytorch -t ${REPO}:$TAG --build-arg BASE_IMAGE=$TORCH_BASE_IMAGE .
    docker push ${REPO}:$TAG
    echo "-----------------------------"
done

NGC_BASE_IMAGES=(
    "nvcr.io/nvidia/pytorch:23.04-py3"
    "nvcr.io/nvidia/pytorch:23.02-py3"
)

for NGC_BASE_IMAGE in ${NGC_BASE_IMAGES[@]};do
    TAG=ngc-`echo $NGC_BASE_IMAGE|sed -E "s/^.+://"`
    docker build -f Dockerfile.ngc -t ${REPO}:$TAG --build-arg BASE_IMAGE=$NGC_BASE_IMAGE .
    docker push ${REPO}:$TAG
    echo "-----------------------------"
done
