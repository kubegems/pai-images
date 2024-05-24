build: 
	docker buildx build --pull=false --platform linux/arm64,linux/amd64 -t kubegems/tensorboard:v1.24.0 . --push
	docker buildx build --pull=false --platform linux/arm64,linux/amd64 -t registry.cn-beijing.aliyuncs.com/kubegems/tensorboard:1.24.0 . --push