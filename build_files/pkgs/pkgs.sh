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

# builds and installs niri-focused-booster
dnf install -y \
    rust \
    cargo
    
git clone https://github.com/1Naim/niri-focused-booster.git
pushd niri-focused-booster
cargo fetch --locked --target "$(rustc --print host-tuple)"
cargo build --release --frozen
cargo install --path .
popd

dnf remove -y \
    rust \
    cargo

rm -rf ./niri-focused-booster


