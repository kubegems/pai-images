#!/bin/bash

set -e

APPNAME=${APPNAME:-"XPAI VsCode"}
TITLE=${TITLE:-"欢迎使用XPAI交互式建模服务！👋"}
DEFAULT_WORKSPACE=${DEFAULT_WORKSPACE:-/data}


AUTH="--auth none"
if [ -n $PASSWORD ];then
    AUTH="--auth password"
fi
/etc/init.d/ssh start

exec /usr/bin/code-server --bind-addr 0.0.0.0:10086 $AUTH -an "$APPNAME" -w "$TITLE" --disable-workspace-trust --disable-update-check  ${DEFAULT_WORKSPACE} "$@"