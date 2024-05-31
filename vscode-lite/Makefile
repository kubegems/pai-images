build: 
	docker buildx build \
	--pull=false \
	--platform linux/arm64,linux/amd64 \
	-t kubegems/vscode:v4.89.1 \
	-t registry.cn-beijing.aliyuncs.com/kubegems/vscode:v4.89.1 . \
	--push