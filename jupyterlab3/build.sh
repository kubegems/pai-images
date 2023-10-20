#!/bin/bash

docker build -f ./Dockerfile.datascience -t harbor.cloudminds.com/pai/jupyterlab:ubuntu-22.04 .
docker push harbor.cloudminds.com/pai/jupyterlab:ubuntu-22.04
