#!/bin/bash

mkdir -p deps
pushd deps

BASE_URL=https://ascend-repo.obs.cn-east-2.myhuaweicloud.com/CANN/CANN%208.2.RC1

getfile() {
    if [[ ! -f $1 ]];then
        wget -O $1 \
            "https://ascend-repo.obs.cn-east-2.myhuaweicloud.com/CANN/CANN%208.2.RC1/${1}?response-content-type=application/octet-stream"
    fi
}
getfiles() {
    getfile $1
    getfile $1.asc
    getfile $1.p7s
}

getfiles "Ascend-cann-kernels-910b_8.2.RC1_linux-aarch64.run"
getfiles "Ascend-cann-toolkit_8.2.RC1_linux-aarch64.run"
getfiles "Ascend-cann-nnal_8.2.RC1_linux-aarch64.run"

cat > KEYS.txt << EOF
This file contains the OPENPGP public keys of Huawei.

Type   Bits/KeyID     Date                 User ID
pub    2048/27a74824  2013-12-30 09:34:54	uid    OpenPGP signature key for Huawei software (created on 30th Dec,2013) <support@huawei.com>

-----BEGIN PGP PUBLIC KEY BLOCK-----
Version: GnuPG v2.0.19 (GNU/Linux)

mQENBFLBPjsBCACtQyXqecsm1a3GvRoPHpfrB9ITrYeN0vfSFlJeL4esOgQuA5l3
ILTS9bdGH9OsLuWnryVcGVRVHrpmjhuqSJycYPn/3VXtUWMm27zVSHrKhOTmm3z2
rIeuOdJzaKpgwtkwRzeuutDPW8GqpwRQaGEOGLNcMv+FRYdjmtVru6SKcC7zjhfY
2/TIj4nGGVCP+ebjQGoLBMjC2o9fJi+UV5IxHnB896YpcRKs+JTaV5KSnQ8fG23D
lDofBgwrl9icaNXm17bPx2WYRutaURS6HKh17Vffv4T4t3BoaKj0xE/cF761FPrD
NIFxSpRqQ3As4kS3UOUFg1/5NUBkev4MI5ifABEBAAG0WU9wZW5QR1Agc2lnbmF0
dXJlIGtleSBmb3IgSHVhd2VpIHNvZnR3YXJlIChjcmVhdGVkIG9uIDMwdGggRGVj
LDIwMTMpIDxzdXBwb3J0QGh1YXdlaS5jb20+iQE3BBMBAgAhBQJSwT47AhsDBgsJ
CAcDAgYVCAIJCgsDFgIBAh4BAheAAAoJEJmtgd8np0gk0GQIAIJKdFLMivJdxlS8
INxZHejGaqToh9GqK1u6HQ3Hp59OKRPINBgd61NFuuOwcO0WqBArXfGLLQpBSWLa
5cIOHrEi+Pq2XkdxL3hZhnw/G/GHIHJTjIHNamTikalCz4B+BcsQ0UnFVKZDTkBA
F9a9Md21dJsgzEaAyqpozd1MKsed4Jcj7gY75L/DSWDdPEfeJCQ1j5RQpxbDn4sg
KiZU314DCz8+Iiz30c3l+WHryYC+g1gMeRWKYlS1waltoqpKJeb5b6VEarJKDJXm
LkV3kCmB8AMq8yS0y92uBR58WNlxw37o01grXaQMvTl7GkBQ20xLFHvIdU9UUzVX
86Xyy7A=
=0zUT
-----END PGP PUBLIC KEY BLOCK-----

EOF

gpg --import KEYS.txt

verify() {
  local file="$1"
  local sig="${file}.asc"

  # 基本参数检查
  if [ -z "$file" ]; then
    echo "用法: gpg_verify <file>" >&2
    return 2
  fi
  if [ ! -f "$file" ]; then
    echo "错误: 找不到文件: $file" >&2
    return 1
  fi
  if [ ! -f "$sig" ]; then
    echo "错误: 找不到签名文件: $sig" >&2
    return 1
  fi

  # 执行验证
  local out
  if ! out=$(gpg --verify "$sig" "$file" 2>&1); then
    # 失败时输出原因摘要
    if echo "$out" | grep -qiE "No public key|缺少公钥|公钥不可用"; then
      echo "${file} 签名验证失败：缺少公钥（请先导入签名者的 GPG 公钥）" >&2
    elif echo "$out" | grep -qi "BAD signature"; then
      echo "${file} 签名验证失败：BAD signature（文件或签名不匹配）" >&2
    else
      echo "${file} 签名验证失败：" >&2
      echo "$out" >&2
    fi
    return 1
  fi

  # 成功
  echo "${file} 签名验证通过"
  return 0
}



gettorch() {
	# all release can be found here: https://download.pytorch.org/whl/torch/
	tfile="torch-2.6.0+cu126-cp310-cp310-linux_aarch64.whl"
	# torch-2.6.0+cpu-cp310-cp310-manylinux_2_28_aarch64.whl
	if [[ ! -f $tfile ]];then
		wget -O $tfile \
			https://download.pytorch.org/whl/cu126/torch-2.6.0%2Bcu126-cp310-cp310-linux_aarch64.whl#sha256=48775b8544e6705aa72256117f33c5f0c3c1ab51cb7abef1989dcfc3cf2e6500
	fi
}

gettorchnpu() {
	if [[ ! -f "torch_npu-2.6.0rc1-cp310-cp310-manylinux_2_28_aarch64.whl" ]];then
		wget -O "torch_npu-2.6.0rc1-cp310-cp310-manylinux_2_28_aarch64.whl"  \
			https://gitcode.com/Ascend/pytorch/releases/download/v7.0.RC1.alpha002-pytorch2.6.0/torch_npu-2.6.0rc1-cp310-cp310-manylinux_2_28_aarch64.whl
	fi
}


gettorch
gettorchnpu

verify "Ascend-cann-kernels-910b_8.2.RC1_linux-aarch64.run"
verify "Ascend-cann-toolkit_8.2.RC1_linux-aarch64.run"
verify "Ascend-cann-nnal_8.2.RC1_linux-aarch64.run"
popd
