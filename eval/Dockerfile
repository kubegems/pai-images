FROM modelscope-registry.cn-hangzhou.cr.aliyuncs.com/modelscope-repo/modelscope:ubuntu22.04-cuda12.4.0-py310-torch2.5.1-1.23.1-LLM
RUN pip install --no-cache-dir sse_starlette cookiecutter
COPY app.py /usr/local/lib/python3.10/site-packages/evalscope/report/app.py
