VERSION=beta1
#EXTRA_BUILD_ARGS += --push
EXTRA_BUILD_ARGS += 

all:
	docker buildx build \
	    -t registry.cn-hangzhou.aliyuncs.com/xiaoshiai/megatron-lm:${VERSION} \
		--platform=linux/amd64 ${EXTRA_BUILD_ARGS} .