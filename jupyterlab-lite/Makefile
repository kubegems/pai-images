build: 
	docker buildx build --pull=false --platform linux/arm64,linux/amd64 -t kubegems/jupyterlab:3.6.7 . --push
	docker buildx build --pull=false --platform linux/arm64,linux/amd64 -t registry.cn-beijing.aliyuncs.com/kubegems/jupyterlab:3.6.7 . --push