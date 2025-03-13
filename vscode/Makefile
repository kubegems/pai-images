VSCODE_VERSION=v4.89.1
DISTRO=ubuntu22.04
CUDA_VERSION=12.4.1
CUDA_TYPE=devel
EXTRA_BUILD_ARGS += --push

all: nvida ascend

cudnn8:
	docker build \
		-t registry.cn-hangzhou.aliyuncs.com/xiaoshiai/vscode:${VSCODE_VERSION}-cuda${CUDA_VERSION}-cudnn8 \
		-t docker.io/xiaoshiai/vscode:${VSCODE_VERSION}-cuda${CUDA_VERSION}-cudnn8 \
		--build-arg=BASE_IMG=nvidia/cuda:${CUDA_VERSION}-cudnn-${CUDA_TYPE}-${DISTRO} \
		--build-arg=VSCODE_VERSION=${VSCODE_VERSION} \
		--platform=linux/amd64 ${EXTRA_BUILD_ARGS} -f Dockerfile .

cann8:
	docker buildx build \
		-t registry.cn-hangzhou.aliyuncs.com/xiaoshiai/vscode:${VSCODE_VERSION}-cann8 \
		-t docker.io/xiaoshiai/vscode:${VSCODE_VERSION}-cann8 \
		--build-arg=BASE_IMG=kubegems/ascend-base:ubuntu2204-py39-cann8 \
		--build-arg=VSCODE_VERSION=${VSCODE_VERSION} \
		--platform=linux/arm64 ${EXTRA_BUILD_ARGS} -f Dockerfile .