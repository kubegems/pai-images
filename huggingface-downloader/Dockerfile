FROM python:3-slim
RUN pip install datasets huggingface_hub
COPY entrypoint.py /entrypoint.py
ENTRYPOINT [ "/entrypoint.py" ]