#!/bin/bash

mkdir -p /workspace
cd /workspace
git clone https://github.com/NVIDIA/Megatron-LM.git
cd Megatron-LM
pip install -e .