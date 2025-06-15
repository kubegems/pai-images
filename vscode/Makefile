VSCODE_VERSION=v4.100.1
DISTRO=ubuntu22.04
CUDA_TYPE=devel
EXTRA_BUILD_ARGS += --push

CUDA1=12.8.1
CUDA2=12.6.3
CUDA3=12.4.1

all: cudnn8-1 cudnn8-2 ascend

cudnn8-1:
	docker buildx build \
		-t registry.cn-hangzhou.aliyuncs.com/xiaoshiai/vscode:${VSCODE_VERSION}-cuda${CUDA1}-cudnn8 \
		-t docker.io/xiaoshiai/vscode:${VSCODE_VERSION}-cuda${CUDA1}-cudnn8 \
		--build-arg=BASE_IMG=nvidia/cuda:${CUDA1}-cudnn-${CUDA_TYPE}-${DISTRO} \
		--build-arg=VSCODE_VERSION=${VSCODE_VERSION} \
		--platform=linux/amd64,linux/arm64 ${EXTRA_BUILD_ARGS} -f Dockerfile .

cudnn8-2:
	docker buildx build \
		-t registry.cn-hangzhou.aliyuncs.com/xiaoshiai/vscode:${VSCODE_VERSION}-cuda${CUDA2}-cudnn8 \
		-t docker.io/xiaoshiai/vscode:${VSCODE_VERSION}-cuda${CUDA2}-cudnn8 \
		--build-arg=BASE_IMG=nvidia/cuda:${CUDA2}-cudnn-${CUDA_TYPE}-${DISTRO} \
		--build-arg=VSCODE_VERSION=${VSCODE_VERSION} \
		--platform=linux/amd64,linux/arm64 ${EXTRA_BUILD_ARGS} -f Dockerfile .

cudnn8-3:
	docker buildx build \
		-t registry.cn-hangzhou.aliyuncs.com/xiaoshiai/vscode:${VSCODE_VERSION}-cuda${CUDA3}-cudnn8 \
		-t docker.io/xiaoshiai/vscode:${VSCODE_VERSION}-cuda${CUDA3}-cudnn8 \
		--build-arg=BASE_IMG=nvidia/cuda:${CUDA3}-cudnn-${CUDA_TYPE}-${DISTRO} \
		--build-arg=VSCODE_VERSION=${VSCODE_VERSION} \
		--platform=linux/amd64,linux/arm64 ${EXTRA_BUILD_ARGS} -f Dockerfile .

cann8:
	docker buildx build \
		-t registry.cn-hangzhou.aliyuncs.com/xiaoshiai/vscode:${VSCODE_VERSION}-cann8 \
		-t docker.io/xiaoshiai/vscode:${VSCODE_VERSION}-cann8 \
		--build-arg=BASE_IMG=kubegems/ascend-base:ubuntu2204-py39-cann8 \
		--build-arg=VSCODE_VERSION=${VSCODE_VERSION} \
		--platform=linux/arm64 ${EXTRA_BUILD_ARGS} -f Dockerfile .