FROM quay.io/pypa/manylinux_2_28_aarch64:2025.10.10-1

RUN cd /usr/local/bin \
    && ln -s /opt/_internal/cpython-3.10.19/bin/pip3.10 pip3.10 \
    && ln -s /opt/_internal/cpython-3.10.19/bin/pip3.10 pip3 \
    && ln -s /opt/_internal/cpython-3.10.19/bin/pip3.10 pip \
    && ln -s python3.10 python3
# 基础工具（bash、coreutils 等 manylinux 已有；补充必要工具）
# 注：manylinux 是只读/极简环境，尽量减少系统层改动
# 如果你的 .run 需要 bash、tar、coreutils，manylinux 已满足；若需要额外依赖，在此添加

# 1) 安装 Ascend 组件（仅在 RUN 中临时挂载 deps，不复制进层）
# 注意：--install 可能需要非交互参数，若需要可加 --quiet 或 --nox11 等
RUN --mount=type=bind,source=deps,target=/deps,readonly \
    bash /deps/Ascend-cann-toolkit_8.2.RC1_linux-aarch64.run --install --quiet && \
    bash /deps/Ascend-cann-kernels-910b_8.2.RC1_linux-aarch64.run --install --quiet && \
    . /usr/local/Ascend/ascend-toolkit/set_env.sh && \
    bash /deps/Ascend-cann-nnal_8.2.RC1_linux-aarch64.run --install --quiet

# 2) 安装 micromamba 并创建 py310 环境（非交互）
# 说明：manylinux 里没有 conda；用 micromamba 体积更小、适合 Docker 构建
ENV MAMBA_ROOT_PREFIX=/opt/conda
SHELL ["/bin/bash", "-c"]
RUN set -eux; \
    curl -LfsS https://micro.mamba.pm/api/micromamba/linux-aarch64/latest | tar -xj -C /usr/local/bin --strip-components=1 bin/micromamba; \
    micromamba create -y -n py310 python=3.10; \
    micromamba clean -a -y

# 3) 用挂载的 deps 安装 torch 与 torch_npu 的 wheel
# 使用 --no-index --find-links=/deps，避免网络下载
RUN --mount=type=bind,source=deps,target=/deps,readonly \
    set -eux; \
    set +u; source /usr/local/Ascend/ascend-toolkit/set_env.sh; set -u; \
    set +u; source /usr/local/Ascend/nnal/atb/set_env.sh || true; set -u; \
    eval "$(micromamba shell hook -s bash)"; \
    micromamba activate py310; \
    python -m pip install --upgrade pip; \
    pip install --find-links=/deps --no-cache-dir /deps/torch-2.6.0+cu126-cp310-cp310-linux_aarch64.whl -i https://download.pytorch.org/whl; \
    pip install --find-links=/deps --no-cache-dir /deps/torch_npu-2.6.0rc1-cp310-cp310-manylinux_2_28_aarch64.whl -i https://download.pytorch.org/whl; \
    pip install --find-links=/deps --no-cache-dir /deps/apex-0.1+ascend-cp310-cp310-linux_aarch64.whl -i https://download.pytorch.org/whl; \
    micromamba deactivate

# 4) 默认激活环境的方式
# 运行容器时通过 bash -lc 自动激活环境，或在 CMD/ENTRYPOINT 里显式激活
ENV PATH=${MAMBA_ROOT_PREFIX}/envs/py310/bin:${PATH}
# 如果 Ascend 运行时变量需要持久化，可在此导入（但很多 set_env.sh 会动态检测，建议在入口脚本中 source）
# 例如：
# ENV ASCEND_INSTALL_PATH=/usr/local/Ascend

WORKDIR /workspace
CMD ["/bin/bash"]
