#!/bin/bash
set -e
source /usr/local/Ascend/ascend-toolkit/set_env.sh
/etc/init.d/ssh start
exec "$@"