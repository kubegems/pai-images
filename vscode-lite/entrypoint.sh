#!/bin/sh
set -e

APPNAME=${APPNAME:-"XPAI VsCode"}
TITLE=${TITLE:-"欢迎使用XPAI交互式建模服务！👋"}
DEFAULT_WORKSPACE=${DEFAULT_WORKSPACE:-/data}


# We do this first to ensure sudo works below when renaming the user.
# Otherwise the current container UID may not exist in the passwd database.
eval "$(fixuid -q)"

if [ "${DOCKER_USER-}" ]; then
  USER="$DOCKER_USER"
  if [ "$DOCKER_USER" != "$(whoami)" ]; then
    echo "$DOCKER_USER ALL=(ALL) NOPASSWD:ALL" | sudo tee -a /etc/sudoers.d/nopasswd > /dev/null
    # Unfortunately we cannot change $HOME as we cannot move any bind mounts
    # nor can we bind mount $HOME into a new home as that requires a privileged container.
    sudo usermod --login "$DOCKER_USER" coder
    sudo groupmod -n "$DOCKER_USER" coder

    sudo sed -i "/coder/d" /etc/sudoers.d/nopasswd
  fi
fi

# Allow users to have scripts run on container startup to prepare workspace.
# https://github.com/coder/code-server/issues/5177
if [ -d "${ENTRYPOINTD}" ]; then
  find "${ENTRYPOINTD}" -type f -executable -print -exec {} \;
fi

AUTH="--auth none"
if [ -n $PASSWORD ];then
    AUTH="--auth password"
fi
/etc/init.d/ssh start
exec dumb-init /usr/bin/code-server --bind-addr 0.0.0.0:10086 $AUTH -an "$APPNAME" -w "$TITLE" --disable-workspace-trust --disable-update-check  ${DEFAULT_WORKSPACE} "$@"