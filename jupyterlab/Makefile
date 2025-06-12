JUPYTER_VERSION=v3.6.7
DISTRO=ubuntu22.04
CUDA_TYPE=devel
EXTRA_BUILD_ARGS += --push

CUDA1=12.8.1
CUDA2=12.4.1

all: cudnn8-1 cudnn8-2 cann8

cudnn8-1:
	docker buildx build \
		-t registry.cn-hangzhou.aliyuncs.com/xiaoshiai/jupyterlab:${JUPYTER_VERSION}-cuda${CUDA1}-cudnn8 \
		-t docker.io/xiaoshiai/jupyterlab:${JUPYTER_VERSION}-cuda${CUDA1}-cudnn8 \
		--build-arg=BASE_IMG=nvidia/cuda:${CUDA1}-cudnn-${CUDA_TYPE}-${DISTRO} \
		--build-arg=JUPYTER_VERSION=${JUPYTER_VERSION} \
		--platform=linux/amd64,linux/arm64 ${EXTRA_BUILD_ARGS} -f Dockerfile .

cudnn8-2:
	docker buildx build \
		-t registry.cn-hangzhou.aliyuncs.com/xiaoshiai/jupyterlab:${JUPYTER_VERSION}-cuda${CUDA2}-cudnn8 \
		-t docker.io/xiaoshiai/jupyterlab:${JUPYTER_VERSION}-cuda${CUDA2}-cudnn8 \
		--build-arg=BASE_IMG=nvidia/cuda:${CUDA2}-cudnn-${CUDA_TYPE}-${DISTRO} \
		--build-arg=JUPYTER_VERSION=${JUPYTER_VERSION} \
		--platform=linux/amd64,linux/arm64 ${EXTRA_BUILD_ARGS} -f Dockerfile .

cann8:
	docker buildx build \
		-t registry.cn-hangzhou.aliyuncs.com/xiaoshiai/jupyterlab:${JUPYTER_VERSION}-cann8 \
		-t docker.io/xiaoshiai/jupyterlab:${JUPYTER_VERSION}-cann8 \
		--build-arg=BASE_IMG=kubegems/ascend-base:ubuntu2204-py39-cann8 \
		--build-arg=JUPYTER_VERSION=${JUPYTER_VERSION} \
		--platform=linux/arm64 ${EXTRA_BUILD_ARGS} -f Dockerfile .