#!/usr/local/env sh
# Builds a small alpine rootfs, and installs octoprint into it.

set -eu

# Alpine packages required to install OctoPrint. lxml builds from source on
# some architectures, so include both libxml2 and libxslt headers/libraries.
# Pillow may be built from source during OctoPrint upgrades, so include zlib/JPEG development headers.
readonly O4A_PKGS='alpine-keys apk-tools gcc python3 py3-pip py3-netifaces libffi-dev libxml2-dev libxslt-dev zlib-dev jpeg-dev python3-dev rust cargo musl-dev curl git linux-headers dropbear p7zip bash unzip ffmpeg ttyd'
# Alpine 3.20 is end-of-life; 3.24 provides current Python/Rust toolchains.
readonly ALPINE_BRANCH='3.24'

case "$ARCH" in
"aarch64")
    ALPINE_ARCH="aarch64";;
"armv7a")
    ALPINE_ARCH="armhf";;
"i686")
    ALPINE_ARCH="x86";;
"x86_64")
    ALPINE_ARCH="x86_64";;
esac

sudo sh scripts/alpine-make-rootfs.sh \
    --arch $ALPINE_ARCH \
    --branch $ALPINE_BRANCH \
    --packages "$O4A_PKGS" \
    --script-chroot \
    build/rootfs.tar.xz ./scripts/setup-alpine-rootfs.sh
