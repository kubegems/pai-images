# syntax=docker/dockerfile:1
FROM docker.io/alpine/git
ARG TARGETOS TARGETARCH
COPY entrypoint.sh /entrypoint.sh
ENTRYPOINT [ "/entrypoint.sh" ]