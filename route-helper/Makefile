
EXTRA_BUILD_ARGS += --push

all:
	docker buildx build \
		-t registry.cn-hangzhou.aliyuncs.com/xiaoshiai/route-helper:latest \
		-t docker.io/xiaoshiai/route-helper:latest \
		--platform=linux/amd64,linux/arm64 ${EXTRA_BUILD_ARGS} -f Dockerfile .
