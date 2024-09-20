#!/bin/sh
if [ -z "$POD_SUBNET" ]; then
  echo "Error: POD_SUBNET is not set."
  exit 1
fi

KUBERNETES_SVC_SUBNET="${KUBERNETES_SVC_SUBNET:-10.96.0.0/22}"


if ip route del default dev eth0; then
  echo "Default route via eth0 deleted."
else
  echo "Warning: Failed to delete default route via eth0. It may not exist."
fi

if ip route add "${POD_SUBNET}" via 169.254.1.1; then
  echo "Route to ${POD_SUBNET} via 169.254.1.1 added."
else
  echo "Error: Failed to add route to ${POD_SUBNET}."
  exit 1
fi

if ip route add ${KUBERNETES_SVC_SUBNET} via 169.254.1.1; then
  echo "Route to ${KUBERNETES_SVC_SUBNET} via 169.254.1.1 added."
else
  echo "Error: Failed to add route to ${KUBERNETES_SVC_SUBNET}."
  exit 1
fi