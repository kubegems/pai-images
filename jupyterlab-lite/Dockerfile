FROM bitnami/python:3.12-debian-12
RUN apt update && \
    apt install -y dumb-init && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*
RUN pip install --no-cache-dir elyra jupyter-lsp jupyterlab-sparkmonitor jupyterlab-system-monitor  -i https://mirrors.cloud.tencent.com/pypi/simple && \
    rm -rf /root/.cache/ 

COPY ./scripts /init-scripts
COPY banner.py /etc/update-motd.d/99-banner
RUN /bin/bash /init-scripts/install-ssh-server.sh

ENV LD_LIBRARY_PATH=/usr/local/nvidia/lib:/usr/local/nvidia/lib64:/usr/local/Ascend/driver/lib64/common:/usr/local/Ascend/driver/lib64/driver

VOLUME /data
COPY entrypoint.sh /usr/bin/entrypoint.sh
ENTRYPOINT ["/usr/bin/entrypoint.sh"]