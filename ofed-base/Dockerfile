FROM nvcr.io/nvidia/pytorch:22.12-py3
USER root
ENV DEBIAN_FRONTEND=noninteractive

# RUN apt-key adv --fetch-keys https://developer.download.nvidia.com/compute/cuda/repos/ubuntu1804/x86_64/3bf863cc.pub
# RUN apt-key adv --fetch-keys https://developer.download.nvidia.com/compute/machine-learning/repos/ubuntu1804/x86_64/7fa2af80.pub

RUN apt update && apt install -y \
    --allow-downgrades \
    --allow-change-held-packages \
    --no-install-recommends \
    build-essential cmake tcsh tcl tk \
    make git curl vim wget ca-certificates \
    iputils-ping net-tools ethtool \
    perl lsb-release  \
    iproute2 pciutils libnl-route-3-200 \
    kmod libnuma1 lsof openssh-server \
    bison libfuse2 dpatch libusb-1.0-0 pkg-config udev \
    swig libelf1 automake libglib2.0-0 \
    autoconf graphviz chrpath flex libnl-3-200 m4 \
    debhelper autotools-dev gfortran libltdl-dev openssh-server \
    libnl-3-dev libnuma-dev libnl-route-3-dev \
    unzip && \
    rm -rf /rm -rf /var/lib/apt/lists/*

ENV MOFED_VER 5.4-3.7.5.0
ENV OS_VER ubuntu20.04
ENV PLATFORM x86_64

# RUN wget https://content.mellanox.com/ofed/MLNX_OFED-${MOFED_VER}/MLNX_OFED_LINUX-${MOFED_VER}-${OS_VER}-${PLATFORM}.tgz && \
COPY ./MLNX_OFED_LINUX-5.4-3.7.5.0-ubuntu20.04-x86_64.tgz .
RUN tar -xvf MLNX_OFED_LINUX-${MOFED_VER}-${OS_VER}-${PLATFORM}.tgz && \
    MLNX_OFED_LINUX-${MOFED_VER}-${OS_VER}-${PLATFORM}/mlnxofedinstall --user-space-only --without-fw-update -q && \
    cd .. && \
    rm -rf ${MOFED_DIR} && \
    rm -rf *.tgz

RUN apt update && apt install -y openmpi-bin pdsh
