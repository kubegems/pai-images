huggingface-downloader:
	docker buildx build  \
	--platform=linux/amd64,linux/arm64  \
	-t registry.cn-hangzhou.aliyuncs.com/xiaoshiai/huggingface-downloader:latest \
	-t registry.cn-beijing.aliyuncs.com/kubegems/huggingface-downloader:latest \
	-t docker.io/kubegems/huggingface-downloader:latest -f Dockerfile \
	--push .