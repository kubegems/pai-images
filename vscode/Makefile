VSCODE_VERSION=v4.89.1
EXTRA_BUILD_ARGS += --push

all: nvida ascend

cudnn8:
	docker buildx build \
		-t registry.cn-beijing.aliyuncs.com/kubegems/vscode:${VSCODE_VERSION}-cudnn8 \
		-t docker.io/kubegems/vscode:${VSCODE_VERSION}-cudnn8 \
		--build-arg=BASE_IMG=nvidia/cuda:12.4.1-cudnn-devel-ubuntu22.04 \
		--build-arg=VSCODE_VERSION=${VSCODE_VERSION} \
		--platform=linux/amd64,linux/arm64 ${EXTRA_BUILD_ARGS} -f Dockerfile.ngc .

cann8:
	docker buildx build \
		-t registry.cn-beijing.aliyuncs.com/kubegems/vscode:${VSCODE_VERSION}-cann8 \
		-t docker.io/kubegems/vscode:${VSCODE_VERSION}-cudnn8 \
		--build-arg=BASE_IMG=kubegems/ascend-base:ubuntu2204-py39-cann8 \
		--build-arg=VSCODE_VERSION=${VSCODE_VERSION} \
		--platform=linux/arm64 ${EXTRA_BUILD_ARGS} -f Dockerfile.ascend .