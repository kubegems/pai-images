VERSION=latest
build:
	docker buildx build \
	--platform=linux/amd64,linux/arm64   \
	-t registry.cn-hangzhou.aliyuncs.com/xiaoshiai/anaconda3:${VERSION} \
	-f Dockerfile \
	--push .
