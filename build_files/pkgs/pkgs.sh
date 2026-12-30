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
