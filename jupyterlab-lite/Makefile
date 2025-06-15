build: 
	docker buildx build --pull=false \
	--platform linux/arm64,linux/amd64 \
	-t xiaoshiai/jupyterlab:3.6.8 \
	-t registry.cn-hangzhou.aliyuncs.com/xiaoshiai/jupyterlab:3.6.8 \
	--push -f Dockerfile .