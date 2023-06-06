#!/bin/bash

APPNAME=${APPNAME:-kubegems-pai}
TITLE=${TITLE:-kubegems-pai-dev-tool}
DEFAULT_WORKSPACE=${DEFAULT_WORKSPACE:-/data}

AUTH="--auth none"
if [ ! -z $PASSWORD ];then
    AUTH="--auth password"
fi

code-server \
    --bind-addr 0.0.0.0:10086 $AUTH \
    -an $APPNAME \
    -w $TITLE
    --disable-workspace-trust
    --disable-update-check
    ${DEFAULT_WORKSPACE}
