# LineageOS 18.1 integration

## Source layout

- Device: `device/topdevice/fg95` (this repository, `lineage-18.1` branch).
- Kernel: `kernel/topdevice/m7332`, from [OpenTVLabs/android_kernel_mstar_m7332](https://github.com/OpenTVLabs/android_kernel_mstar_m7332/tree/lineage-18.1) (`lineage-18.1` branch).
- Vendor: `vendor/topdevice/fg95`, actual authorized vendor inputs and makefiles.
- Android source: LineageOS `lineage-18.1`, including the ATV product recipes.

The tracked kernel defconfig is `arch/arm/configs/topdevice_m7332_defconfig`. The source profile declares ARM, raw Image and Clang r383902; it must be reconciled with the exact configuration of the working TV kernel. The build integration is not yet qualified.

## Product

The product is `lineage_fg95-user`. The first targets for development are the Android system and vendor image builds, with kernel compilation from source configured separately. Do not use a generic phone-product configuration for this TV.

The vendor makefiles are required, not silently optional. Boot packaging, recovery, super and OTA output are intentionally disabled pending validation. No stock Image or complete vendor.img is required as a build input.

No build, hardware test or flash of this product has been performed.

Upstream reference: [LineageOS 18.1 kernel build rules](https://github.com/LineageOS/android_vendor_lineage/blob/lineage-18.1/build/tasks/kernel.mk).
