#!/bin/bash

RUN curl -L -o /tmp/install.conda.sh https://repo.anaconda.com/archive/Anaconda3-2023.03-1-Linux-x86_64.sh && bash /tmp/install.conda.sh -b && rm -fr /tmp/install.conda.sh
ENV PATH="${PATH}:/root/anaconda3/bin"
