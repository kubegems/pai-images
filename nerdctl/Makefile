NERDCTL_VERSION=v2.1.2
EXTRA_BUILD_ARGS += --push

build:
	docker buildx build \
		-t registry.cn-hangzhou.aliyuncs.com/xiaoshiai/nerdctl:${NERDCTL_VERSION} \
		-t docker.io/xiaoshiai/nerdctl:${NERDCTL_VERSION} \
		--build-arg=NERDCTL_VERSION=${NERDCTL_VERSION} \
		--build-arg=BASE_IMG=busybox:stable \
		--platform=linux/amd64,linux/arm64 ${EXTRA_BUILD_ARGS} -f Dockerfile .