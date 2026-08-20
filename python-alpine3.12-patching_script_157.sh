#!/bin/sh
# Copa dry-run patch script
# Image : python:alpine3.12
# OS    : alpine 3.12.7
# Packages (9): libcrypto1.1, libssl1.1, expat, zlib, apk-tools, busybox, ncurses-libs, ncurses-terminfo-base, xz-libs
#
# Usage:
#   docker exec -it <running-container> sh /path/to/patch.sh
# Or apply during build:
#   docker run --rm --entrypoint sh python:alpine3.12 /path/to/patch.sh
#
# NOTE: This mirrors the commands Copa runs via BuildKit internally.
# Copa uses llb.Diff+Merge so the patched image has a smaller layer;
# this script may produce a slightly larger layer but fixes the same CVEs.
set -e

apk update
apk add --no-cache libcrypto1.1 libssl1.1 expat zlib apk-tools busybox ncurses-libs ncurses-terminfo-base xz-libs
apk upgrade --no-cache libcrypto1.1 libssl1.1 expat zlib apk-tools busybox ncurses-libs ncurses-terminfo-base xz-libs
