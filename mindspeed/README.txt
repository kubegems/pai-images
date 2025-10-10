# mindspeed 是用nerdctl构建的，有必要可以替换成docker

steps:
0. 构建apex华为补丁版本，cd apex-builder &&  bash build.sh
1. 执行download.sh 下载依赖, 记得将0步骤生成的 whl 文件复制到 deps 目录,它通常在 apex-builder/apex-build/apex/apex/dist/ 这个目录下
2. 构建基础镜像: nerdctl build -t xiaoshiai.cn/mindspeed/base:v1 .
3. 构建mindspeed-llm: cd llm && nerdctl build -t xiaoshiai.cn/mindspeed/llm:v1 .
3. 构建mindspeed-mm: cd mm && nerdctl build -t xiaoshiai.cn/mindspeed/mm:v1 .

