#!/bin/sh
set -eu

if [ ! -z $PASSWORD ];then
  exec dumb-init jupyter lab --allow-root --ip=0.0.0.0  --port=10086 --ServerApp.token="${PASSWORD}" "$@"
else
  exec dumb-init jupyter lab --allow-root --ip=0.0.0.0  --port=10086 "$@"
fi