FROM juicedata/mount:ce-v1.0.4
# compile minio-gateway by yourself
# git clone https://github.com/juicedata/minio.git && cd minio && make build
RUN wget https://s3.harix.iamidata.com/juiceFS/minio-gateway -O /tmp/minio-gateway.tmp && \
    chmod +x /tmp/minio-gateway.tmp && \
    mv -f /tmp/minio-gateway.tmp /usr/local/bin/minio-gateway
