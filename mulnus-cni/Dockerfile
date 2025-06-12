ARG CNI_VERSION
FROM --platform=$BUILDPLATFORM  busybox:stable
ARG TARGETARCH
ARG CNI_VERSION

ENV ARCH=${TARGETARCH}

RUN mkdir /cni && cd /cni && \
    wget https://github.com/containernetworking/plugins/releases/download/v1.7.1/cni-plugins-linux-${ARCH}-${CNI_VERSION}.tgz && \
    tar xf cni-plugins-linux-${ARCH}-${CNI_VERSION}.tgz && \
    rm cni-plugins-linux-${ARCH}-${CNI_VERSION}.tgz