#!/bin/bash
#
# Copyright (C) 2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

(
    DEVICE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
    TOP_DIR="${ANDROID_BUILD_TOP:-$(pwd)}"

    apply_patch() {
        local repo_dir="$1"
        local patch_file="$2"
        local patch_name="$3"

        if [ -f "${patch_file}" ] && [ -d "${TOP_DIR}/${repo_dir}" ]; then
            if git -C "${TOP_DIR}/${repo_dir}" apply --check "${patch_file}" >/dev/null 2>&1; then
                echo "[samsung-sdm845] Applying ${patch_name} to ${repo_dir}..."
                git -C "${TOP_DIR}/${repo_dir}" apply "${patch_file}"
            fi
        fi
    }

    apply_patch "frameworks/base" "${DEVICE_DIR}/patches/0001-SystemUI-screenrecord-Fix-recording-on-high-res-disp.patch" "SystemUI screenrecord patch"
    apply_patch "system/libhidl" "${DEVICE_DIR}/patches/0002-system-libhidl-mark-product-available.patch" "libhidl product_available patch"
    apply_patch "system/libhwbinder" "${DEVICE_DIR}/patches/0003-system-libhwbinder-mark-product-available.patch" "libhwbinder product_available patch"
    apply_patch "build/soong" "${DEVICE_DIR}/patches/0004-build-soong-ensure-api-35-in-final-api-levels.patch" "build/soong API 35 NDK variants patch"
    apply_patch "packages/modules/Virtualization" "${DEVICE_DIR}/patches/0005-Virtualization-provide-default-microdroid-kernel-pre.patch" "Virtualization microdroid kernel patch"
    apply_patch "packages/apps/Nfc" "${DEVICE_DIR}/patches/0006-packages-apps-Nfc-add-apex_available-platform-for-Nf.patch" "packages/apps/Nfc platform apex_available patch"
    apply_patch "frameworks/native" "${DEVICE_DIR}/patches/0007-frameworks-native-ScreenCaptureOutput-prevent-UAF.patch" "SurfaceFlinger ScreenCaptureOutput UAF patch"
    apply_patch "system/security" "${DEVICE_DIR}/patches/0008-system-security-km_compat-allow-earlyBootEnded-fallback.patch" "keystore2 km_compat earlyBootEnded fallback patch"
    apply_patch "system/core" "${DEVICE_DIR}/patches/0009-system-core-rootdir-init.rc-disable-earlyBootEnded.patch" "init.rc disable earlyBootEnded patch"
    apply_patch "system/keymaster" "${DEVICE_DIR}/patches/0010-system-keymaster-disable-libkeymaster3device-for-prebuilt.patch" "system/keymaster disable libkeymaster3device patch"
    apply_patch "hardware/samsung" "${DEVICE_DIR}/patches/0011-hardware-samsung-support-dual_role_usb-and-torch-recovery.patch" "hardware/samsung dual_role_usb and torch recovery patch"
)
