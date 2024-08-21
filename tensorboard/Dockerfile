FROM ubuntu:20.04
RUN apt update && \
    apt install -y python3 python3-pip && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*
RUN pip install --no-cache-dir tensorboard==2.14.0 six && \
    rm -rf /root/.cache/ 