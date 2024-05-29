FROM bitnami/python:3.12-debian-12
RUN apt update && \
    apt install -y dumb-init && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*
RUN pip install elyra jupyter-lsp jupyterlab-sparkmonitor jupyterlab-system-monitor  && \
    rm -rf /root/.cache/ 
COPY entrypoint.sh /usr/bin/entrypoint.sh
VOLUME /data
ENV LD_LIBRARY_PATH=/usr/local/nvidia/lib:/usr/local/nvidia/lib64:/usr/local/Ascend/driver/lib64/common:/usr/local/Ascend/driver/lib64/driver
ENTRYPOINT ["/usr/bin/entrypoint.sh"]