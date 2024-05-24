build: 
	docker buildx build --pull=false --platform linux/arm64,linux/amd64 -t kubegems/vscode:4.89.1 . --push
	docker buildx build --pull=false --platform linux/arm64,linux/amd64 -t registry.cn-beijing.aliyuncs.com/kubegems/vscode:4.89.1 . --push