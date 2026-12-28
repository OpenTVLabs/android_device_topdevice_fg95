# SPDX-License-Identifier: Apache-2.0
# FG95 Android 11 integration scaffold. Keep board-specific, unverified
# settings in the separately maintained authorized vendor configuration.

DEVICE_PATH := device/topdevice/fg95

TARGET_ARCH := arm
TARGET_ARCH_VARIANT := armv7-a-neon
TARGET_CPU_ABI := armeabi-v7a
TARGET_CPU_ABI2 := armeabi
TARGET_CPU_VARIANT := generic

TARGET_BOARD_PLATFORM := m7332

# Used by kernel-integrating Android build systems. The kernel checkout and
# exact qualified configuration are maintained outside this public tree.
TARGET_KERNEL_SOURCE := kernel/topdevice/m7332

# Required, not optional: do not fabricate partition geometry, boot policy,
# firmware packaging parameters or vendor ABI configuration.
include vendor/topdevice/fg95/BoardConfigVendor.mk
