#
# Copyright (C) 2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/samsung/crownqltechn

# Assert
TARGET_OTA_ASSERT_DEVICE := crownqltechn,crownqltezh

# Kernel
TARGET_KERNEL_CONFIG := lineage_crownqltechn_defconfig

# Partitions
BOARD_SYSTEMIMAGE_PARTITION_SIZE := 5019533312
BOARD_VENDORIMAGE_PARTITION_SIZE := 861929472

# Properties
TARGET_VENDOR_PROP += $(DEVICE_PATH)/vendor.prop

# Inherit from common
include device/samsung/sdm845-common/BoardConfigCommon.mk

# Inherit from the proprietary version
include vendor/samsung/crownqltechn/BoardConfigVendor.mk
