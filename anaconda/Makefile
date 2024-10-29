VERSION=v0.0.4
build:
	docker buildx build \
	--platform=linux/amd64,linux/arm64   \
	-t registry.cn-beijing.aliyuncs.com/kubegems/anaconda3:${VERSION} \
	-t docker.io/xiaoshiai/anaconda3:${VERSION} \
	-f Dockerfile \
	--push .