CNI_VERSION=v1.7.1
EXTRA_BUILD_ARGS += --push

build:
	docker buildx build \
		-t registry.cn-hangzhou.aliyuncs.com/xiaoshiai/cni:${CNI_VERSION} \
		-t docker.io/xiaoshiai/cni:${CNI_VERSION} \
		--build-arg=CNI_VERSION=${CNI_VERSION} \
		--platform=linux/amd64,linux/arm64 ${EXTRA_BUILD_ARGS} -f Dockerfile .
