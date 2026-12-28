# External vendor integration

This project is intentionally separated from OEM binary material. The public tree expects an authorized local vendor checkout at `vendor/topdevice/fg95`.

Required integration files to be authored or supplied with permission:

- `BoardConfigVendor.mk`: verified board build parameters, partition geometry and boot image configuration.
- `fg95-vendor.mk`: reviewed vendor package and file declarations for the target.
- Device-specific interfaces and service configuration required for graphics/display, audio, multimedia, input, networking, power and storage.
- Compatible vendor interface manifests and platform policy, obtained or implemented with the appropriate rights.

The exact package inventory must be checked against the Android 11 reference and its distribution rights before being added. The public `proprietary-files.txt` is deliberately an empty inventory template, not a working extraction manifest.

No download or distribution of factory binaries is provided. No changes to boot verification, access controls or security policy are implied by this integration skeleton.
