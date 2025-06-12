ARG NERDCTL_VERSION
ARG BASE_IMG
FROM --platform=$BUILDPLATFORM  ${BASE_IMG}

ARG NERDCTL_VERSION
ARG TARGETARCH

ENV VERSION=${NERDCTL_VERSION}
ENV ARCH=${TARGETARCH}

RUN mkdir /nerdctl && cd /nerdctl && \
    wget https://github.com/containerd/nerdctl/releases/download/${VERSION}/nerdctl-${VERSION#v}-linux-${ARCH}.tar.gz && \
    tar -xvzf nerdctl-${VERSION#v}-linux-${ARCH}.tar.gz -C /bin && \
    chmod +x /bin/nerdctl && \
    rm -rf /nerdctl
