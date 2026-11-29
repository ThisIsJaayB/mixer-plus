#!/bin/zsh
# SPDX-License-Identifier: GPL-3.0-or-later

# Builds the fork's release and packages it as a disk image:
# dist/JaysHub-Mixer-Plus-<version>.dmg, ready to attach to a GitHub release.
#
# Without an Apple Developer ID the image is not notarized: on first launch
# macOS asks the person to allow it under System Settings > Privacy & Security.
set -euo pipefail
cd "$(dirname "$0")/.."

./build.sh --dist
APP_NAME="JaysHub Mixer Plus" DMG_NAME="JaysHub-Mixer-Plus" ./Tools/make-dmg.sh
