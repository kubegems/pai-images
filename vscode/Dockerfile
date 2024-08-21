ARG BASE_IMG
FROM ${BASE_IMG}

RUN apt update && apt install -y curl && apt-get clean && rm -rf /var/lib/apt/lists/*
COPY ./scripts /init-scripts

RUN /bin/bash /init-scripts/install-conda.sh
ENV PATH="${PATH}:/root/miniconda3/bin"

RUN /bin/bash /init-scripts/install-code-server.sh

ENV LD_LIBRARY_PATH=/usr/local/nvidia/lib:/usr/local/nvidia/lib64:/usr/local/Ascend/driver/lib64/common:/usr/local/Ascend/driver/lib64/driver
COPY entrypoint.sh /entrypoint.sh
ENTRYPOINT ["/entrypoint.sh"]
