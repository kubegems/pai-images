LLAMA_FACTORY_VERSION=v0.9.1
#EXTRA_BUILD_ARGS += --push
EXTRA_BUILD_ARGS += 

all: nvida ascend

nvidia:
	docker buildx build \
		-t registry.cn-hangzhou.aliyuncs.com/xiaoshiai/llama-factory-ngc:${LLAMA_FACTORY_VERSION} \
		-t docker.io/xiaoshiai/llama-factory-ngc:${LLAMA_FACTORY_VERSION} \
		--build-arg=LLAMA_FACTORY_VERSION=${LLAMA_FACTORY_VERSION} \
		--platform=linux/amd64 ${EXTRA_BUILD_ARGS} -f Dockerfile.ngc .

ascend:
	docker buildx build --network=host \
		-t registry.cn-hangzhou.aliyuncs.com/xiaoshiai/llama-factory-ascend:${LLAMA_FACTORY_VERSION} \
		-t docker.io/xiaoshiai/llama-factory-ascend:${LLAMA_FACTORY_VERSION} \
		--build-arg=BASE_IMG=kubegems/ascend-base:ubuntu2204-py39-cann8 \
		--build-arg=LLAMA_FACTORY_VERSION=${LLAMA_FACTORY_VERSION} \
		--platform=linux/arm64 ${EXTRA_BUILD_ARGS} -f Dockerfile.ascend .