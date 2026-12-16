FROM docker:29.10.2@sha256:13e787938caa6db4659ffe840640dddf1c406e2cff139d315df75c3407345ca5 AS download
RUN apk add curl
ENV BUILDX_VERSION=v0.39.1
RUN curl --fail -L -o /docker-buildx \
    https://github.com/docker/buildx/releases/download/${BUILDX_VERSION}/buildx-${BUILDX_VERSION}.linux-amd64

FROM docker:29.10.2@sha256:13e787938caa6db4659ffe840640dddf1c406e2cff139d315df75c3407345ca5
RUN mkdir -p ~/.docker/cli-plugins/
COPY --from=download /docker-buildx /root/.docker/cli-plugins/docker-buildx
RUN chmod a+x ~/.docker/cli-plugins/docker-buildx
