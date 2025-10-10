#!/bin/bash

TOOL=nerdctl

cat > Dockerfile <<EOF
FROM quay.io/pypa/manylinux_2_28_aarch64:2025.10.10-1

# Set pip
RUN cd /usr/local/bin \
    && ln -s /opt/_internal/cpython-3.9.24/bin/pip3.9 pip3.9 \
    && ln -s /opt/_internal/cpython-3.10.19/bin/pip3.10 pip3.10 \
    && ln -s /opt/_internal/cpython-3.11.14/bin/pip3.10 pip3.11 \
    && ln -s python3.10 python3

# Set pip source
RUN mkdir /root/.pip \
    && echo "[global]" > /root/.pip/pip.conf \
    && echo "index-url=https://mirrors.aliyun.com/pypi/simple" >> /root/.pip/pip.conf \
    && echo "trusted-host=mirrors.aliyun.com" >> /root/.pip/pip.conf \
    && echo "timeout=120" >> /root/.pip/pip.conf

# Install pip package(build)

RUN pip3.9 install pyyaml  \
    && pip3.9 install --force-reinstall setuptools==65.7.0

RUN pip3.10 install pyyaml  \
    && pip3.10 install --force-reinstall setuptools==65.7.0

WORKDIR /home
EOF

if [[ ! -f builder.txt ]];then
	$TOOL build -t manylinux-builder:v1 .
	echo "manylinux-builder:v1" >  builder.txt
fi

if [[ ! -f install.sh ]];then
	cat > install.sh << EOF
cd /home/apex

rm -fr apex

pip3.10 install --upgrade pip setuptools wheel

pip3.10 install /home/torch-2.6.0+cu126-cp310-cp310-linux_aarch64.whl -i https://download.pytorch.org/whl

# git clone https://ghfast.top/https://github.com/NVIDIA/apex

bash scripts/build.sh --python=3.10
EOF
fi

mkdir -p apex-build
pushd apex-build
if [[ ! -d apex ]];then
	git clone -b master https://gitcode.com/Ascend/apex.git
fi
popd

if [[ ! -f "torch-2.6.0+cu126-cp310-cp310-linux_aarch64.whl" ]];then
	wget https://download.pytorch.org/whl/cu126/torch-2.6.0%2Bcu126-cp310-cp310-linux_aarch64.whl
fi

$TOOL run --network host -it \
	-v `pwd`/torch-2.6.0+cu126-cp310-cp310-linux_aarch64.whl:/home/torch-2.6.0+cu126-cp310-cp310-linux_aarch64.whl \
	-v `pwd`/install.sh:/home/install.sh \
    -v `pwd`/apex-build/apex:/home/apex manylinux-builder:v1 bash /home/install.sh
