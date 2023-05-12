#!/bin/bash

APPNAME=${APPNAME:-kubegems-pai}
TITLE=${TITLE:-kubegems-pai-dev-tool}
DEFAULT_WORKSPACE=${DEFAULT_WORKSPACE:-/data}

code-server \
    --bind-addr 0.0.0.0:10086 \
    --auth password \
    -an $APPNAME \
    -w $TITLE
    --disable-workspace-trust
    --disable-update-check
    ${DEFAULT_WORKSPACE}
