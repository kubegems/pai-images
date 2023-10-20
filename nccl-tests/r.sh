#!/bin/bash

mpirun --allow-run-as-root \
--mca btl_openib_allow_ib 1 \
--mca orte_base_help_aggregate 1 \
--mca btl_tcp_if_include 192.168.5.0/24 \
--hostfile hosts \
-host test-nccl-7hh6g,test-nccl-p6vr6 \
-np 2 \
./build/reduce_scatter_perf  -b 264M -e 4096M -f 2 -g 6
# ./build/gather_perf -b 264M -e 4096M -f 2 -g 6
# ./build/all_reduce_perf -b 264M -e 4096M -f 2 -g 6
# ./build/all_gather_perf -b 264M -e 4096M -f 2 -g 6



# --mca 添加mca参数
# btl_openib_allow_ib 开启使用ib
# btl_tcp_if_include 指定卡范围，多个逗号分隔,可以cidr
# btl_tcp_if_exclude 指定排除卡范围，多个逗号分隔 
# orte_base_help_aggregate 是否禁用错误聚合信息 1开启，0关闭
