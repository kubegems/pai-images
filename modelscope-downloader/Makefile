modelscope-downloader:
	docker buildx build  \
	--platform=linux/amd64,linux/arm64  \
	-t registry.cn-beijing.aliyuncs.com/kubegems/modelscope-downloader:latest \
	-t docker.io/kubegems/modelscope-downloader:latest -f Dockerfile \
	--push .