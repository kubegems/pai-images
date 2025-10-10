#!/bin/bash

git clone https://gitcode.com/Ascend/MindSpeed-MM.git

# 可以用mirror https://ghfast.top
git clone https://ghfast.top/https://github.com/NVIDIA/Megatron-LM
cd Megatron-LM
git checkout core_v0.12.1
cp -r megatron ../MindSpeed-MM/
cd ..
cd MindSpeed-MM
mkdir logs
mkdir data
mkdir ckpt
