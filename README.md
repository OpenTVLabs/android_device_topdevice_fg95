# Android device tree for Topdevice FG95

Independent device configuration for the Topdevice TDTV50BS06U television (EL.MT9602-FG95, MediaTek/MStar M7332).

**Status: early integration scaffold.** The original Android 11 firmware has been brought up with a custom kernel by the device owner. Building and booting an Android ROM from this device tree have not been verified. This repository does not contain an installable image.

| Target | Observed reference |
| --- | --- |
| Device codename (project) | fg95 |
| Board | EL.MT9602-FG95 |
| SoC | M7332 |
| Architecture | ARM32 / ARMv7-A userspace |
| CPU family | Cortex-A53 |
| Factory Android | 11 (API 30) |
| Factory vendor VNDK | 30 |
| Kernel generation | Linux 4.19.116 |
| Partition model | Dynamic partitions |

## Source layout

| Component | Repository |
| --- | --- |
| Device configuration | This repository (`device/topdevice/fg95`) |
| Kernel | [fakelog/android_kernel_topdevice_m7332](https://github.com/fakelog/android_kernel_topdevice_m7332) — private, access-controlled repository |
| Vendor integration | `vendor/topdevice/fg95` — external, authorized local sources and binaries only |

The kernel is maintained separately. Its access restrictions and applicable Linux kernel licenses are independent of this device tree's license.

The product definition is `aosp_fg95`. The public board configuration deliberately requires an authorized, separate vendor board configuration. There are unresolved device-specific partition, boot, HAL and platform policy details; no flashable output is claimed.

See [board notes](docs/board.md), [vendor requirements](docs/vendor-requirements.md), and the [AOSP device configuration guide](https://source.android.com/docs/setup/create/new-device).

## License

New configuration and documentation authored for this repository are licensed under Apache-2.0 (see [LICENSE](LICENSE)). OEM firmware, third-party libraries, factory configuration files, kernel sources and decompiled code are not included and are not covered by this license. No proprietary binary redistribution rights are asserted.

This is an independent community project, unaffiliated with the original manufacturer.
