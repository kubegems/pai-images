FROM nvcr.io/nvidia/pytorch:24.01-py3

COPY install-megatron.sh /tmp/install-megatron.sh
RUN chmod +x /tmp/install-megatron.sh && \
    /tmp/install-megatron.sh && \
    rm -rf /tmp/install-megatron.sh
WORKDIR /workspace/Megatron-LM
COPY train_gpt.sh train_gpt.sh
