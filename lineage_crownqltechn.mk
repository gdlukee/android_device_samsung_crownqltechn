#
# Copyright (C) 2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

$(call inherit-product, device/samsung/crownqltechn/device.mk)

WITH_ADB_INSECURE := true

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

# Device identifier. This must come after all inclusions.
PRODUCT_NAME := lineage_crownqltechn
PRODUCT_DEVICE := crownqltechn
PRODUCT_BRAND := samsung
PRODUCT_MODEL := SM-N9600
PRODUCT_MANUFACTURER := samsung

# Boot animation
TARGET_SCREEN_HEIGHT := 2960
TARGET_SCREEN_WIDTH := 1440

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="crownqltezh-user 10 QP1A.190711.020 N9600ZHU9FVH2 release-keys" \
    BuildFingerprint=samsung/crownqltezh/crownqltechn:10/QP1A.190711.020/N9600ZHU9FVH2:user/release-keys

PRODUCT_GMS_CLIENTID_BASE := android-samsung
