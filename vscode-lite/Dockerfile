FROM codercom/code-server:4.100.1-ubuntu
USER root
ENV DEBIAN_FRONTEND=noninteractive

COPY ./scripts /init-scripts
COPY banner.py /etc/update-motd.d/99-banner

RUN /bin/bash /init-scripts/install-ssh-server.sh
ENV LD_LIBRARY_PATH=/usr/local/nvidia/lib:/usr/local/nvidia/lib64:/usr/local/Ascend/driver/lib64/common:/usr/local/Ascend/driver/lib64/driver

VOLUME /data
COPY entrypoint.sh /usr/bin/entrypoint.sh
ENTRYPOINT ["/usr/bin/entrypoint.sh"]