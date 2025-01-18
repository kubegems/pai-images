FROM python:3.10
RUN pip install textattack datasets
COPY . /app
WORKDIR /app
RUN python init.py
ENTRYPOINT [ "python", "/app/main.py" ]