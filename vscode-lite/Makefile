build: 
	docker buildx build \
	--pull=false \
	--platform linux/arm64,linux/amd64 \
	-t xiaoshiai/vscode:v4.100.1 \
	-t registry.cn-hangzhou.aliyuncs.com/xiaoshiai/vscode:v4.100.1 \
	--push -f Dockerfile .