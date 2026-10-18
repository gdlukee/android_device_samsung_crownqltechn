#!/bin/bash
#
# Copyright (C) 2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

(
    DEVICE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
    PATCH_FILE="${DEVICE_DIR}/patches/0001-SystemUI-screenrecord-Fix-recording-on-high-res-disp.patch"
    TOP_DIR="${ANDROID_BUILD_TOP:-$(pwd)}"

    if [ -f "${PATCH_FILE}" ] && [ -d "${TOP_DIR}/frameworks/base" ]; then
        if git -C "${TOP_DIR}/frameworks/base" apply --check "${PATCH_FILE}" >/dev/null 2>&1; then
            echo "[samsung-sdm845] Applying SystemUI screenrecord patch to frameworks/base..."
            git -C "${TOP_DIR}/frameworks/base" apply "${PATCH_FILE}"
        fi
    fi
)
