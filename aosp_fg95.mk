# SPDX-License-Identifier: Apache-2.0
# Product identity for an independent Android 11 port, not stock properties.

$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_base.mk)
$(call inherit-product, device/topdevice/fg95/device.mk)

PRODUCT_NAME := aosp_fg95
PRODUCT_DEVICE := fg95
PRODUCT_BRAND := Topdevice
PRODUCT_MODEL := TDTV50BS06U
PRODUCT_MANUFACTURER := Topdevice
PRODUCT_CHARACTERISTICS := tv
