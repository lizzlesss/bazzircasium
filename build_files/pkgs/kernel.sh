#!/usr/bin/env bash
set -ouex pipefail

pushd /usr/lib/kernel/install.d
mv 05-rpmostree.install 05-rpmostree.install.bak
mv 50-dracut.install 50-dracut.install.bak
printf '%s\n' '#!/bin/sh' 'exit 0' > 05-rpmostree.install
printf '%s\n' '#!/bin/sh' 'exit 0' > 50-dracut.install
chmod +x 05-rpmostree.install 50-dracut.install
popd

readarray -t OLD_KERNELS < <(rpm -qa 'kernel-*')
if (( ${#OLD_KERNELS[@]} )); then
    rpm -e --justdb --nodeps "${OLD_KERNELS[@]}"
    dnf5 versionlock delete "${OLD_KERNELS[@]}" || true
    rm -rf /usr/lib/modules/*
    rm -rf /lib/modules/*
fi

dnf5 -y install \
    /tmp/kernel-rpms/kernel-[0-9]*.rpm \
    /tmp/kernel-rpms/kernel-core-*.rpm \
    /tmp/kernel-rpms/kernel-modules-*.rpm \
    /tmp/akmods-rpms/ublue-os/ublue-os-akmods-addons*.rpm

pushd /usr/lib/kernel/install.d
mv -f 05-rpmostree.install.bak 05-rpmostree.install
mv -f 50-dracut.install.bak 50-dracut.install
popd

# Installs NVIDIA kernel modules and drivers from prebuilt RPMs
echo "==> Running NVIDIA installer..."
IMAGE_NAME="SKIP_PACKAGE_INSTALL" \
    AKMODNV_PATH="/tmp/rpms/nvidia" \
    MULTILIB=1 \
    /tmp/rpms/nvidia/ublue-os/nvidia-install.sh

systemctl disable nvidia-persistenced.service

dnf5 versionlock add kernel kernel-core kernel-modules kernel-modules-core kernel-modules-extra

QUALIFIED_KERNEL="$(rpm -qa | grep -P 'kernel-(|'"${KERNEL_FLAVOR:-ogc}"'-)(\d+\.\d+\.\d+)' | sed -E 's/kernel-(|'"${KERNEL_FLAVOR:-ogc}"'-)//' | head -n 1)"

cat << 'EOF' > /usr/lib/dracut/dracut.conf.d/99-nvidia-lockdown.conf
force_drivers+=" nvidia nvidia_modeset nvidia_uvm nvidia_drm "
EOF

/usr/bin/dracut --no-hostonly --kver "${QUALIFIED_KERNEL}" --reproducible -v --add ostree -f "/lib/modules/${QUALIFIED_KERNEL}/initramfs.img"
chmod 0600 "/lib/modules/${QUALIFIED_KERNEL}/initramfs.img"
