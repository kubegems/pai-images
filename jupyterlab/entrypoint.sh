#!/bin/sh
set -e

/etc/init.d/ssh start

if [ -n $JUPYTER_TOKEN ];then
  exec dumb-init jupyter lab --allow-root --ip=0.0.0.0  --port=10086 --config=/root/.jupyter/jupyter_notebook_config.py --ServerApp.token="${JUPYTER_TOKEN}" "$@"
else
  exec dumb-init jupyter lab --allow-root --ip=0.0.0.0  --port=10086 --config=/root/.jupyter/jupyter_notebook_config.py "$@"
fi