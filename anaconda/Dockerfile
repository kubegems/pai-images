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

RUN mkdir -p /.cache && chown -R 1000:1000 /.cache && mkdir -p /.conda && chown -R 1000:1000 /.conda && touch /.condarc && chown 1000:1000 /.condarc
RUN mkdir -p /.local && chown -R 1000:1000 /.local && mkdir -p /.config && chown -R 1000:1000 /.config

ENV PATH=/usr/local/miniconda3/bin:$PATH
WORKDIR /datas
COPY conda.sh /datas/conda.sh
RUN chmod +x /datas/conda.sh
CMD [/bin/bash]
