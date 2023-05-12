FROM juicedata/mount:ce-v1.0.4
RUN wget https://s3.harix.iamidata.com/juiceFS/minio-gateway -O /tmp/minio-gateway.tmp && \
    chmod +x /tmp/minio-gateway.tmp && \
    mv -f /tmp/minio-gateway.tmp /usr/local/bin/minio-gateway