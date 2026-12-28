# Vendor integration

The build produces its own vendor image. It does not copy a complete factory vendor partition image.

The expected local vendor source path is `vendor/topdevice/fg95` (or an explicitly configured `FG95_VENDOR_PATH`). A local vendor_proprietary checkout can be integrated there, preserving the necessary module declarations and file destinations.

Provide:

- `BoardConfigVendor.mk` for independently verified board/vendor configuration.
- `fg95-vendor.mk` for the actual vendor packages and reviewed file declarations.
- Compatible graphics, display, audio, input, multimedia, networking, storage and power interfaces, plus their real service and VINTF configurations.

An earlier metadata inventory identified 57 selected ordinary vendor files (26 ELF files and 31 configuration/init records). That inventory is not yet a complete dependency closure. Do not infer that the kernel source alone replaces proprietary userspace implementations.

This repository contains no vendor binaries. The commented inventory template is deliberately incomplete until the actual vendor checkout and its build definitions are reconciled. No blank or fake hardware services are provided.
