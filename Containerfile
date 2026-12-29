ARG FEDORA_VERSION=45
ARG KERNEL_VERSION=7.3.9-ogc2.1.fc${FEDORA_VERSION}

FROM ghcr.io/ublue-os/akmods:ogc-${FEDORA_VERSION}-${KERNEL_VERSION}.x86_64 AS akmods
FROM ghcr.io/ublue-os/akmods-extra:ogc-${FEDORA_VERSION}-${KERNEL_VERSION}.x86_64 AS akmods-extra
FROM ghcr.io/ublue-os/akmods-nvidia-open:ogc-${FEDORA_VERSION}-${KERNEL_VERSION} AS nvidia-open

FROM scratch AS ctx
COPY build_files /
COPY system_files /system_files

FROM ghcr.io/zirconium-dev/zirconium:latest

RUN --mount=type=bind,from=ctx,source=/,target=/ctx \
    --mount=type=cache,dst=/var/cache \
    --mount=type=cache,dst=/var/log \
    --mount=type=tmpfs,dst=/tmp \
    --mount=type=bind,from=akmods,source=/kernel-rpms,target=/tmp/kernel-rpms \
    --mount=type=bind,from=akmods,source=/rpms,target=/tmp/akmods-rpms \
    --mount=type=bind,from=akmods-extra,source=/rpms,target=/tmp/akmods-extra-rpms \
    --mount=type=bind,from=akmods-nvidia-open,source=/rpms,target=/tmp/rpms/nvidia \
    /ctx/build.sh

#RUN bootc container lint
