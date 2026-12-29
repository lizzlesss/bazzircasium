#!/usr/bin/env bash

set -eoux pipefail

dnf install -y \
    gamescope \
    mangohud \
    scx-scheds-nightly \
    scx-tools \
    steam \
    waydroid
