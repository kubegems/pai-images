# syntax=docker/dockerfile:1
FROM ubuntu:20.04
RUN apt-get update && \
    apt-get install -y wget bzip2 gcc make && \
    rm -rf /var/lib/apt/lists/*  && \
    ARCH=$(uname -m) && \
    if [ "$ARCH" = "aarch64" ]; then \
        wget https://repo.anaconda.com/miniconda/Miniconda3-latest-Linux-aarch64.sh -O /tmp/miniconda.sh; \
    else \
        wget https://repo.anaconda.com/miniconda/Miniconda3-latest-Linux-x86_64.sh -O /tmp/miniconda.sh; \
    fi && \ 
    bash /tmp/miniconda.sh -bfp /usr/local && rm -rf /tmp/miniconda.sh
    
ENV PATH=/usr/local/miniconda3/bin:$PATH
RUN conda config --add default_channels https://mirrors.tuna.tsinghua.edu.cn/anaconda/pkgs/main && \
    conda config --add default_channels https://mirrors.tuna.tsinghua.edu.cn/anaconda/pkgs/free && \
    conda config --add default_channels https://mirrors.tuna.tsinghua.edu.cn/anaconda/pkgs/r && \
    conda config --set show_channel_urls yes
COPY conda.sh /conda.sh
RUN chmod +x /conda.sh
CMD [/bin/bash]