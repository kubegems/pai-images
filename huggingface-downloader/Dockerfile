FROM python:3.11
RUN pip install datasets huggingface_hub kubernetes
COPY entrypoint.py /entrypoint.py
ENTRYPOINT [ "/entrypoint.py" ]