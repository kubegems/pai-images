ARG BASE_IMG
FROM ${BASE_IMG}

RUN apt update && apt install -y curl && apt-get clean && rm -rf /var/lib/apt/lists/*
COPY ./scripts /init-scripts
COPY banner.py /etc/update-motd.d/99-banner

RUN /bin/bash /init-scripts/install-conda.sh
ENV PATH="${PATH}:/root/anaconda3/bin"

RUN /bin/bash /init-scripts/install-code-server.sh
RUN /bin/bash /init-scripts/install-ssh-server.sh
ENV LANG=en_US.UTF-8
ENV LANGUAGE=en_US:en
ENV LC_ALL=en_US.UTF-8

ENV LD_LIBRARY_PATH=/usr/local/nvidia/lib:/usr/local/nvidia/lib64:/usr/local/Ascend/driver/lib64/common:/usr/local/Ascend/driver/lib64/driver
COPY entrypoint.sh /entrypoint.sh
ENTRYPOINT ["/entrypoint.sh"]
