build: 
	docker buildx build --pull=false \
	--platform linux/arm64,linux/amd64 \
	-t xiaoshiai/jupyterlab:3.6.7 \
	-t registry.cn-hangzhou.aliyuncs.com/xiaoshiai/jupyterlab:3.6.7 \
	--push -f Dockerfile .