LLAMA_FACTORY_VERSION=v0.7.1

EXTRA_BUILD_ARGS += --push 

all: llama-factory-ngc llama-factory-ascend

llama-factory-ngc:
	docker buildx build \
		-t registry.cn-beijing.aliyuncs.com/kubegems/llama-factory-ngc:${LLAMA_FACTORY_VERSION} \
		-t docker.io/kubegems/llama-factory-ngc:${LLAMA_FACTORY_VERSION} \
		--build-arg=LLAMA_FACTORY_VERSION=${LLAMA_FACTORY_VERSION} \
		--platform=linux/amd64 ${EXTRA_BUILD_ARGS} -f Dockerfile.ngc .

llama-factory-ascend:
	docker buildx build \
		-t registry.cn-beijing.aliyuncs.com/kubegems/llama-factory-ascend:${LLAMA_FACTORY_VERSION} \
		-t docker.io/kubegems/llama-factory-ascend:${LLAMA_FACTORY_VERSION} \
		--build-arg=LLAMA_FACTORY_VERSION=${LLAMA_FACTORY_VERSION} \
		--platform=linux/arm64 ${EXTRA_BUILD_ARGS} -f Dockerfile.ascend .