#!/usr/bin/env bash

set -eoux pipefail

dnf remove -y \
    niri

dnf config-manager enable \
    terra

dnf install -y \
    android-tools \
    btrfs-assistant \
    dmemcg-booster \
    mangohud \
    scx-scheds-nightly \
    scx-tools \
    steam \
    terra-release-extras

dnf config-manager enable \
    terra-extras

dnf install -y \
    terra-gamescope \
    terra-mangohud \
    waydroid-nvidia

# copr
dnf copr enable -y yalter/niri-git
dnf copr enable -y duxlabs/dms-git
dnf copr enable -y duxlabs/dux-repo 

echo "priority=1" | tee -a /etc/yum.repos.d/_copr:copr.fedorainfracloud.org:yalter:niri-git.repo
echo "priority=1" | tee -a /etc/yum.repos.d/_copr:copr.fedorainfracloud.org:duxlabs:dms-git.repo
echo "priority=1" | tee -a /etc/yum.repos.d/_copr:copr.fedorainfracloud.org:duxlabs:dux-repo.repo

dnf install -y \
    --enablerepo="copr:copr.fedorainfracloud.org:yalter:niri-git" \
    --allowerasing \
    --setopt install_weak_deps=false \
    niri \
    swaybg

dnf upgrade -y \
    --enablerepo="copr:copr.fedorainfracloud.org:duxlabs:dms-git" \
    --allowerasing \
    dms

dnf install -y \
    --enablerepo="copr:copr.fedorainfracloud.org:duxlabs:dux-repo" \
    --allowerasing \
    dux-greeter-git
