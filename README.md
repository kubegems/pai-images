# PAI Images

This repository contains the Dockerfiles for the images used in the [PAI](https://github.com/kubegems/pai) project.

## 镜像命名规则

镜像名称格式为 `<name>:<version>`

- 其中 `name` 为该镜像的主要用途，例如 base 为基础镜像，code-server 为代码编辑器镜像，jupyter 为 Jupyter 镜像等。
- 其中 `version` 为该镜像的版本号，版本号相对复杂。

版本号有几类命名规则：

- `<version>` 格式，例如 `1.0.0`。适合简单镜像，里面只包含了单一内容，或者用户可以不需要知晓内部版本的镜像。
- `<version>-(package+version)+`格式，在简单格式基础上使用 `-` 将多个内部组件和版本组合到tag上。例如 `pytorch:2.3-cuda12.5-ubuntu22.04`.

不允许非标准的 tag 命名规则。

## Build

```sh
make <参数>
```

使用docker buildx ls如果没有arm平台，需手动安装buildx工具包 
```
apt install -y qemu-user-static binfmt-support
docker buildx create --use --name mybuilder --driver docker-container
docker buildx inspect --bootstrap
```

