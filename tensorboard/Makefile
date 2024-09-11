build: 
	docker buildx build --pull=false --platform linux/arm64,linux/amd64 -t xiaoshiai/tensorboard:v1.24.0 . --push
	docker buildx build --pull=false --platform linux/arm64,linux/amd64 -t registry.cn-hangzhou.aliyuncs.com/xiaoshiai/tensorboard:1.24.0 . --push