FROM codercom/code-server:4.89.1-ubuntu
COPY entrypoint.sh /usr/bin/entrypoint.sh
VOLUME /data
ENV LD_LIBRARY_PATH=/usr/local/nvidia/lib:/usr/local/nvidia/lib64:/usr/local/Ascend/driver/lib64/common:/usr/local/Ascend/driver/lib64/driver
ENTRYPOINT ["/usr/bin/entrypoint.sh"]