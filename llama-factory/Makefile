LLAMA_FACTORY_VERSION=v0.7.1
EXTRA_BUILD_ARGS += --push

all: nvida ascend

nvidia:
	docker buildx build \
		-t registry.cn-beijing.aliyuncs.com/kubegems/llama-factory-ngc:${LLAMA_FACTORY_VERSION} \
		-t docker.io/kubegems/llama-factory-ngc:${LLAMA_FACTORY_VERSION} \
		--build-arg=LLAMA_FACTORY_VERSION=${LLAMA_FACTORY_VERSION} \
		--platform=linux/amd64 ${EXTRA_BUILD_ARGS} -f Dockerfile.ngc .

ascend:
	docker buildx build \
		-t registry.cn-beijing.aliyuncs.com/kubegems/llama-factory-ascend:${LLAMA_FACTORY_VERSION} \
		-t docker.io/kubegems/llama-factory-ascend:${LLAMA_FACTORY_VERSION} \
		--build-arg=BASE_IMG=kubegems/ascend-base:ubuntu2204-py39-cann8 \
		--build-arg=LLAMA_FACTORY_VERSION=${LLAMA_FACTORY_VERSION} \
		--platform=linux/arm64 ${EXTRA_BUILD_ARGS} -f Dockerfile.ascend .