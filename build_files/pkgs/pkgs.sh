#!/usr/bin/env bash

set -eoux pipefail

dnf config-manager enable \
    terra

dnf install -y \
    btrfs-assistant \
    dmemcg-booster \
    gamescope \
    mangohud \
    scx-scheds-nightly \
    scx-tools \
    steam \
    terra-release-extras

dnf config-manager enable \
    terra-extras

dnf install -y \
    waydroid-nvidia


