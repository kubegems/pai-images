ARG from
FROM ${from}

COPY ./scripts /init-scripts
RUN /bin/bash /init-scripts/slim.sh

RUN apt update && apt install -y curl git wget vim

COPY tmp/install.conda.sh /tmp/install.conda.sh
RUN /bin/bash /init-scripts/install-conda.sh
ENV PATH="${PATH}:/root/anaconda3/bin"

