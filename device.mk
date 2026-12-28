# SPDX-License-Identifier: Apache-2.0

PRODUCT_SHIPPING_API_LEVEL := 30
PRODUCT_USE_DYNAMIC_PARTITIONS := true
PRODUCT_USE_DYNAMIC_PARTITION_SIZE := true

# Assemble system and vendor from their respective build-time inputs.
# Product/system_ext are embedded in the system logical partition.
PRODUCT_BUILD_SYSTEM_IMAGE := true
PRODUCT_BUILD_SYSTEM_OTHER_IMAGE := false
PRODUCT_BUILD_VENDOR_IMAGE := true
PRODUCT_BUILD_PRODUCT_IMAGE := false
PRODUCT_BUILD_SYSTEM_EXT_IMAGE := false
PRODUCT_BUILD_ODM_IMAGE := false
PRODUCT_BUILD_CACHE_IMAGE := false
PRODUCT_BUILD_USERDATA_IMAGE := false

# Boot image packaging, recovery, super and OTA are separate integration
# milestones. Do not create an installable image from this initial product.
PRODUCT_BUILD_RAMDISK_IMAGE := false
PRODUCT_BUILD_BOOT_IMAGE := false
PRODUCT_BUILD_RECOVERY_IMAGE := false
PRODUCT_BUILD_SUPER_PARTITION := false

# The external vendor module declarations must describe the real HALs,
# configuration and services. They may include authorized proprietary
# components; a prebuilt complete vendor.img is not used.
FG95_VENDOR_PATH ?= vendor/topdevice/fg95
$(call inherit-product, $(FG95_VENDOR_PATH)/fg95-vendor.mk)
