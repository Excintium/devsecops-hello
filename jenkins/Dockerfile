FROM jenkins/jenkins:lts-jdk21
USER root
# Cliente Docker (CLI y buildx) copiado desde la imagen oficial
COPY --from=docker:cli /usr/local/bin/docker /usr/local/bin/docker
COPY --from=docker:cli /usr/local/libexec/docker/cli-plugins/docker-buildx /usr/local/libexec/docker/cli-plugins/docker-buildx
