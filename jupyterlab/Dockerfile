ARG BASE_IMG
FROM ${BASE_IMG}

RUN apt update && \
    apt install -y curl dumb-init python3-pip && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

COPY ./scripts /init-scripts
RUN /bin/bash /init-scripts/install-conda.sh
ENV PATH="${PATH}:/root/miniconda3/bin"

RUN pip install --upgrade pip -i https://mirrors.cloud.tencent.com/pypi/simple && \
    pip cache purge && \
    pip install --no-cache-dir --default-timeout=1000 elyra jupyter-lsp jupyterlab-sparkmonitor jupyterlab-system-monitor && \
    rm -rf /root/.cache/ 

VOLUME /data
ENV LD_LIBRARY_PATH=/usr/local/nvidia/lib:/usr/local/nvidia/lib64:/usr/local/Ascend/driver/lib64/common:/usr/local/Ascend/driver/lib64/driver
COPY entrypoint.sh /usr/bin/entrypoint.sh
ENTRYPOINT ["/usr/bin/entrypoint.sh"]
