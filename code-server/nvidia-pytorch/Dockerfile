FROM nvcr.io/nvidia/pytorch:23.04-py3

RUN curl -fsSL https://code-server.dev/install.sh | sh && \
    code-server --install-extension njzy.stats-bar && \
    code-server --install-extension ms-python.python && \
    code-server --install-extension ms-toolsai.jupyter-renderers && \
    code-server --install-extension ms-toolsai.jupyter-keymap && \
    code-server --install-extension ms-toolsai.vscode-jupyter-cell-tags && \
    code-server --install-extension ms-toolsai.vscode-jupyter-slideshow && \
    code-server --install-extension ms-toolsai.jupyter
    
COPY entrypoint.sh /entrypoint.sh
ENTRYPOINT ["/entrypoint.sh"]
