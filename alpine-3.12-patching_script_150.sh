#!/bin/sh
# Copa dry-run patch script
# Image : alpine:3.12
# OS    : alpine 3.12.12
# Packages (1): zlib
#
# Usage:
#   docker exec -it <running-container> sh /path/to/patch.sh
# Or apply during build:
#   docker run --rm --entrypoint sh alpine:3.12 /path/to/patch.sh
#
# NOTE: This mirrors the commands Copa runs via BuildKit internally.
# Copa uses llb.Diff+Merge so the patched image has a smaller layer;
# this script may produce a slightly larger layer but fixes the same CVEs.
set -e

apk update
apk add --no-cache zlib
apk upgrade --no-cache zlib
