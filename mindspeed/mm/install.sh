#!/bin/bash

git clone https://gitcode.com/Ascend/MindSpeed-MM.git

# 基于 https://ghfast.top 加速
git clone https://ghfast.top/https://github.com/NVIDIA/Megatron-LM
cd Megatron-LM
git checkout core_v0.12.1
cp -r megatron ../MindSpeed-MM/
cd ..
cd MindSpeed-MM
mkdir logs
mkdir data
mkdir ckpt
# 将pyproject.toml的torch版本换成2.6.0,保持torch的版本一致
sed -i 's/"torch==2\.7\.1"/"torch==2\.6\.0"/' pyproject.toml

# 安装加速库
git clone https://gitcode.com/Ascend/MindSpeed.git
cd MindSpeed
# checkout commit from MindSpeed core_v0.12.1
git checkout 5176c6f5f133111e55a404d82bd2dc14a809a6ab
pip install -r requirements.txt
pip3 install -e .
cd ..
# 安装其余依赖库
pip install -e .

# 安装transformers指定版本
git clone https://ghfast.top/https://github.com/huggingface/transformers
cd transformers
git checkout fa56dcc2a
pip install -e .
