FROM docker:29.10.2@sha256:ea4198646b458d9ba65d6d44df09d10552b16f0daf72d19444efbaa0f1c5728e AS download
RUN apk add curl
ENV BUILDX_VERSION=v0.39.1
RUN curl --fail -L -o /docker-buildx \
    https://github.com/docker/buildx/releases/download/${BUILDX_VERSION}/buildx-${BUILDX_VERSION}.linux-amd64

FROM docker:29.10.2@sha256:ea4198646b458d9ba65d6d44df09d10552b16f0daf72d19444efbaa0f1c5728e
RUN mkdir -p ~/.docker/cli-plugins/
COPY --from=download /docker-buildx /root/.docker/cli-plugins/docker-buildx
RUN chmod a+x ~/.docker/cli-plugins/docker-buildx
