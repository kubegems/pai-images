FROM nvcr.io/nvidia/pytorch:22.06-py3
USER root
WORKDIR /works
ENV DEBIAN_FRONTEND=noninteractive
RUN apt update && apt install -y libnccl2 libnccl-dev unzip

ENV MOFED_VER 5.4-3.7.5.0
ENV OS_VER ubuntu20.04
ENV PLATFORM x86_64

RUN apt-get install -y --allow-downgrades --allow-change-held-packages --no-install-recommends \
        build-essential cmake tcsh tcl tk \
        make git curl vim wget ca-certificates \
        iputils-ping net-tools ethtool \
        perl lsb-release  \
        iproute2 pciutils libnl-route-3-200 \
        kmod libnuma1 lsof openssh-server \
        swig libelf1 automake libglib2.0-0 \
        autoconf graphviz chrpath flex libnl-3-200 m4 \
        debhelper autotools-dev gfortran libltdl-dev && \
        rm -rf /rm -rf /var/lib/apt/lists/*

# RUN wget https://content.mellanox.com/ofed/MLNX_OFED-${MOFED_VER}/MLNX_OFED_LINUX-${MOFED_VER}-${OS_VER}-${PLATFORM}.tgz && \
COPY ./MLNX_OFED_LINUX-5.4-3.7.5.0-ubuntu20.04-x86_64.tgz .
RUN tar -xvf MLNX_OFED_LINUX-${MOFED_VER}-${OS_VER}-${PLATFORM}.tgz && \
    MLNX_OFED_LINUX-${MOFED_VER}-${OS_VER}-${PLATFORM}/mlnxofedinstall --user-space-only --without-fw-update -q && \
    cd .. && \
    rm -rf ${MOFED_DIR} && \
    rm -rf *.tgz

RUN wget https://github.com/NVIDIA/nccl-tests/archive/refs/heads/master.zip && unzip master.zip

WORKDIR /works/nccl-tests-master

RUN apt install -y openmpi-bin libopenmpi-dev
RUN make MPI=1 MPI_HOME=/usr/lib/x86_64-linux-gnu/openmpi
RUN apt install -y openssh-server
COPY ssh /root/.ssh
COPY /entrypoint.sh /entrypoint.sh
ENTRYPOINT ["/entrypoint.sh"]
