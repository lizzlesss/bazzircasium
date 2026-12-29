#!/usr/bin/env bash

set -eoux pipefail

dnf config-manager enable \
    terra

dnf install -y \
    gamescope \
    mangohud \
    scx-scheds-nightly \
    scx-tools \
    steam \
    waydroid-nvidia
