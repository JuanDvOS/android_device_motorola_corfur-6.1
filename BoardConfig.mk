#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/motorola/corfur

# Kernel
KERNEL_PREBUILT_PATH := device/motorola/corfur-kernel/6.1

# Inherit from motorola sm6375-common
SM6375_DEVICE_MANIFEST_FILE := $(DEVICE_PATH)/manifest-common.xml
include device/motorola/sm6375-common/BoardConfigCommon.mk

# Bootloader
TARGET_BOOTLOADER_BOARD_NAME := corfur
BOARD_KERNEL_CMDLINE += androidboot.hab.product=corfur

# HIDL
DEVICE_MANIFEST_FILE += $(DEVICE_PATH)/manifest.xml
DEVICE_FRAMEWORK_COMPATIBILITY_MATRIX_FILE += $(DEVICE_PATH)/framework_compatibility_matrix.xml

# Kernel Modules
BOARD_VENDOR_KERNEL_MODULES_BLOCKLIST_FILE := $(DEVICE_PATH)/modules.blocklist

# Partitions
BOARD_MOT_DP_GROUP_SIZE := 7251951616
BOARD_SUPER_PARTITION_SIZE := 14512291840

# Properties
TARGET_PRODUCT_PROP += $(DEVICE_PATH)/product.prop
TARGET_SYSTEM_EXT_PROP += $(DEVICE_PATH)/system_ext.prop
TARGET_VENDOR_PROP += $(DEVICE_PATH)/vendor.prop

# Recovery
TARGET_RECOVERY_UI_MARGIN_HEIGHT := 90

# Security
BOOT_SECURITY_PATCH := 2024-01-01
VENDOR_SECURITY_PATCH := $(BOOT_SECURITY_PATCH)

# Verified Boot
BOARD_AVB_ROLLBACK_INDEX := 16
BOARD_AVB_VBMETA_SYSTEM_ROLLBACK_INDEX := 16

# inherit from the proprietary version
include vendor/motorola/corfur/BoardConfigVendor.mk
