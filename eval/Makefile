EVAL_VERSION=v0.13.0
EXTRA_BUILD_ARGS += --push
#EXTRA_BUILD_ARGS += 

all: x86 arm64

x86:
	docker buildx build \
		-t registry.cn-hangzhou.aliyuncs.com/xiaoshiai/llm-eval:${EVAL_VERSION} \
		-t docker.io/xiaoshiai/llm-eval:${EVAL_VERSION} \
		--platform=linux/amd64 ${EXTRA_BUILD_ARGS} -f Dockerfile .

arm64:
	docker buildx build \
		-t registry.cn-hangzhou.aliyuncs.com/xiaoshiai/llm-eval:${EVAL_VERSION} \
		-t docker.io/xiaoshiai/llm-eval:${EVAL_VERSION} \
		--platform=linux/arm64 ${EXTRA_BUILD_ARGS} -f Dockerfile .
