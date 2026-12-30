# SPDX-License-Identifier: Apache-2.0

DEVICE_PATH := device/topdevice/fg95

TARGET_ARCH := arm
TARGET_ARCH_VARIANT := armv7-a-neon
TARGET_CPU_VARIANT := generic
TARGET_CPU_ABI := armeabi-v7a
TARGET_CPU_ABI2 := armeabi
TARGET_BOARD_PLATFORM := m7332

# 32-bit userspace and kernel, with the Android 11 Binder wire ABI.
TARGET_USES_64_BIT_BINDER := true
BOARD_VNDK_VERSION := current

# Build against the separately maintained source tree, not an OEM Image.
TARGET_KERNEL_SOURCE := kernel/topdevice/m7332
TARGET_KERNEL_ARCH := arm
TARGET_KERNEL_HEADER_ARCH := arm
TARGET_KERNEL_CONFIG := topdevice_m7332_defconfig
BOARD_KERNEL_IMAGE_NAME := Image
TARGET_KERNEL_CLANG_COMPILE := true
TARGET_KERNEL_CLANG_VERSION := r383902
KERNEL_CLANG_TRIPLE := CLANG_TRIPLE=arm-linux-gnueabi-
KERNEL_LD := LD=ld.lld

TARGET_NO_BOOTLOADER := true
TARGET_NO_RECOVERY := true

# Logical partition geometry confirmed by the Android 11 reference.
TARGET_USERIMAGES_USE_EXT4 := true
BOARD_SYSTEMIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_SYSTEMIMAGE_PARTITION_SIZE := 1464733696
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_VENDORIMAGE_PARTITION_SIZE := 249065472

TARGET_COPY_OUT_VENDOR := vendor
TARGET_COPY_OUT_PRODUCT := system/product
TARGET_COPY_OUT_SYSTEM_EXT := system/system_ext

BOARD_BUILD_SYSTEM_ROOT_IMAGE := false
BOARD_SUPER_PARTITION_SIZE := 2225078272
BOARD_SUPER_PARTITION_GROUPS := group_oem
BOARD_GROUP_OEM_SIZE := 2220883968
BOARD_GROUP_OEM_PARTITION_LIST := system vendor

# A real board/vendor integration is required. Do not construct an empty
# hardware image by treating an absent vendor tree as optional.
FG95_VENDOR_PATH ?= vendor/topdevice/fg95
include $(FG95_VENDOR_PATH)/BoardConfigVendor.mk
