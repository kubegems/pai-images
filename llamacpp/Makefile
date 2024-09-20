LLAMA_CPP_VERSION=b3716

EXTRA_BUILD_ARGS += --push

all: ngc

ngc:
	rm -rf llama.cpp
	git clone -b ${LLAMA_CPP_VERSION} --depth 1 https://github.com/ggerganov/llama.cpp.git
	docker buildx build \
		-t registry.cn-hangzhou.aliyuncs.com/xiaoshiai/llama-cpp-ngc:${LLAMA_CPP_VERSION} \
		-t docker.io/xiaoshiai/llama-cpp-ngc:${LLAMA_CPP_VERSION} \
		--platform=linux/amd64 ${EXTRA_BUILD_ARGS} -f Dockerfile .
