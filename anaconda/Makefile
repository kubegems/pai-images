amd64:
	docker buildx build \
	--platform=linux/amd64   \
	-t registry.cn-beijing.aliyuncs.com/kubegems/anaconda3-amd:v0.0.3 \
	-f Dockerfile.amd \
	--push .

arm64:
	docker buildx build \
	--platform=linux/arm64   \
	-t registry.cn-beijing.aliyuncs.com/kubegems/anaconda3-arm:v0.0.3 \
	-f Dockerfile.arm \
	--push .

all: amd64 arm64
	docker buildx imagetools create -t registry.cn-beijing.aliyuncs.com/kubegems/anaconda3:v0.0.3 \
	registry.cn-beijing.aliyuncs.com/kubegems/anaconda3-arm:v0.0.3 \
	registry.cn-beijing.aliyuncs.com/kubegems/anaconda3-amd:v0.0.3