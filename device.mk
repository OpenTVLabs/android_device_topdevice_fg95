# SPDX-License-Identifier: Apache-2.0

PRODUCT_SHIPPING_API_LEVEL := 30
PRODUCT_USE_DYNAMIC_PARTITIONS := true

# Required vendor modules and board integration belong to an authorized
# local vendor tree; the public scaffold cannot assemble a complete ROM alone.
$(call inherit-product, vendor/topdevice/fg95/fg95-vendor.mk)
