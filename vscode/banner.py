#!/usr/bin/env python3

# File: banner.py
# Author: Link Ma <maqing@xiaoshiai.cn>
# Created: 2025-06-15
# Version: 1.0.0
# License: AGPL-2.0

import os
import subprocess
from datetime import datetime
from tabulate import tabulate

def run(cmd):
    return subprocess.check_output(cmd, shell=True, text=True).strip()

import os

def get_cpu_limit():
    # 默认返回 None，代表无限制
    cpu_limit = None

    # cgroups v1
    quota_path_v1 = "/sys/fs/cgroup/cpu/cpu.cfs_quota_us"
    period_path_v1 = "/sys/fs/cgroup/cpu/cpu.cfs_period_us"

    # cgroups v2 (unified hierarchy)
    quota_path_v2 = "/sys/fs/cgroup/cpu.max"

    try:
        if os.path.exists(quota_path_v1) and os.path.exists(period_path_v1):
            with open(quota_path_v1) as f:
                quota = int(f.read().strip())
            with open(period_path_v1) as f:
                period = int(f.read().strip())
            if quota > 0 and period > 0:
                cpu_limit = round(quota / period, 2)
        elif os.path.exists(quota_path_v2):
            with open(quota_path_v2) as f:
                content = f.read().strip()
                if content and not content.startswith("max"):
                    quota, period = map(int, content.split())
                    if quota > 0 and period > 0:
                        cpu_limit = round(quota / period, 2)
    except Exception as e:
        cpu_limit = None

    return cpu_limit

def get_memory_limit_gb():
    limit = None

    try:
        # cgroups v1
        v1_path = "/sys/fs/cgroup/memory/memory.limit_in_bytes"
        # cgroups v2
        v2_path = "/sys/fs/cgroup/memory.max"

        if os.path.exists(v1_path):
            with open(v1_path) as f:
                value = int(f.read().strip())
                # 排除无限制的极大值
                if value < 1 << 60:
                    limit = round(value / (1024 ** 3), 2)
        elif os.path.exists(v2_path):
            with open(v2_path) as f:
                content = f.read().strip()
                if content != "max":
                    value = int(content)
                    limit = round(value / (1024 ** 3), 2)
    except Exception:
        pass

    return limit  # None 表示未限制

print("=" * 50)
print("🚀 欢迎使用晓石XPAI智算平台")
print("💪 每一次训练，都是一次向智能进化的探索")
print("⚠️ 容器重启后数据会丢失,重要数据请持久化在数据盘!")
print("=" * 50)
print()


# 基本信息采集
cpu_model = run("grep -m1 'model name' /proc/cpuinfo | cut -d: -f2").strip()
cpu_limit = get_cpu_limit()
if cpu_limit is not None and cpu_limit > 1:
    cpu = f"{cpu_model} * {cpu_limit}"
else:
    cpu = cpu_model
mem_limit = get_memory_limit_gb()
mem = f"{mem_limit} GB" if mem_limit else "unlimited"

# GPU & CUDA 信息
gpu = "N/A"
cuda = "N/A"
import shutil
try:
    if shutil.which("nvidia-smi"):
        gpu_list = run("nvidia-smi --query-gpu=name --format=csv,noheader").splitlines()
        if gpu_list:
            gpu_model = gpu_list[0]
            gpu_count = len(gpu_list)
            gpu = f"{gpu_model} * {gpu_count}" if gpu_count > 1 else gpu_model
        cuda_raw = run("nvidia-smi | grep 'CUDA Version' | head -n1")
        if "CUDA Version" in cuda_raw:
            try:
                cuda = cuda_raw.split("CUDA Version:")[1].split()[0]
            except IndexError:
                cuda = "N/A"
    else:
        gpu = "N/A"
        cuda = "N/A"
except subprocess.CalledProcessError:
    # 提取 CUDA 版本（兼容性最好方式）
    gpu = "N/A"
    cuda = "N/A"

# 表头与内容（横向表格）
headers = ["CPU (Cores)","Memory(GB)", "GPU", "CUDA"]
values = [cpu, mem, gpu, cuda]

# 输出横向表格
print("系统配置")
print(tabulate([values], headers=headers, tablefmt="grid"))

# 表格 2：JuiceFS 挂载信息
from wcwidth import wcswidth

def pad_chinese(text, width):
    text = str(text)
    actual_width = wcswidth(text)
    padding = width - actual_width
    return text + ' ' * max(padding, 0)

# 固定列宽（可以微调）
col_widths = [20, 10, 10, 10, 8]

headers = ["挂载路径", "总大小", "已用", "可用", "使用率"]
headers_padded = [pad_chinese(h, col_widths[i]) for i, h in enumerate(headers)]

# 重新采集 JuiceFS 挂载信息
juicefs_lines = run("df -h | grep -Ei 'juicefs|/datas' || true").splitlines()
juicefs_table = []
for line in juicefs_lines:
    parts = line.split()
    if len(parts) >= 6:
        mount_path = parts[-1]
        size, used, avail, usage = parts[1:5]
        row_raw = [mount_path, size, used, avail, usage]
        row_padded = [pad_chinese(row_raw[i], col_widths[i]) for i in range(5)]
        juicefs_table.append(row_padded)

if juicefs_table:
    print("\n数据卷状态")
    print(tabulate(juicefs_table, headers=headers_padded, tablefmt="grid"))