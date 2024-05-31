#!/bin/bash

ARCH=$(uname -m)

if [[ $ARCH == "x86_64" ]]; then
    CONDA_URL="https://repo.anaconda.com/archive/Anaconda3-2023.03-1-Linux-x86_64.sh"
elif [[ $ARCH == "aarch64" ]]; then
    CONDA_URL="https://repo.anaconda.com/archive/Anaconda3-2023.03-1-Linux-aarch64.sh"
else
    echo "Unsupported architecture: $ARCH"
    exit 1
fi

INSTALL_SCRIPT="/tmp/install.conda.sh"

if [[ ! -f $INSTALL_SCRIPT ]]; then
    curl -L -o $INSTALL_SCRIPT $CONDA_URL
fi

bash $INSTALL_SCRIPT -b && rm -fr $INSTALL_SCRIPT
