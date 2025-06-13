ARG BASE_IMG
FROM ${BASE_IMG}

RUN apt update && \
    apt install -y curl dumb-init python3-pip git && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

COPY ./scripts /init-scripts
COPY banner.py /etc/update-motd.d/99-banner
RUN /bin/bash /init-scripts/install-conda.sh
ENV PATH="${PATH}:/root/anaconda3/bin/"
RUN /bin/bash /init-scripts/install-ssh-server.sh

#RUN pip install --break-system-packages --no-cache-dir --default-timeout=1000 elyra jupyter-lsp jupyterlab-sparkmonitor jupyterlab-system-monitor  && \

VOLUME /datas
ENV LD_LIBRARY_PATH=/usr/local/nvidia/lib:/usr/local/nvidia/lib64:/usr/local/Ascend/driver/lib64/common:/usr/local/Ascend/driver/lib64/driver
ADD jupyter_notebook_config.py /root/.jupyter/jupyter_notebook_config.py
COPY entrypoint.sh /usr/bin/entrypoint.sh
ENTRYPOINT ["/usr/bin/entrypoint.sh"]
