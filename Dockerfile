FROM almalinux:latest

RUN dnf -y install podman yum-utils \
    && yum-config-manager --add-repo https://download.docker.com/linux/rhel/docker-ce.repo \
    && dnf install -y docker-ce-cli containerd.io docker-compose-plugin docker-buildx-plugin \
    && dnf -y clean all

    ENV PATH=$PATH:/usr/libexec/docker/cli-plugins/

ENTRYPOINT [ "podman", "system", "service", "--time=0", "unix:///var/run/docker.sock" ]