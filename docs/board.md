# Board reference

The project targets TDTV50BS06U, board EL.MT9602-FG95, M7332, ARM32 userspace and Android 11. The factory kernel reference is Linux 4.19.116 and the vendor VNDK reference is 30.

The reference device uses dynamic partitions. The product identity and architecture declarations in this repository are a starting point rather than a copy of the factory configuration. A conservative generic ARM CPU variant is used initially; performance tuning and the exact vendor ABI require qualification.

## Complete before building a release

- Confirm the board-specific partition geometry, filesystem configuration and update format against the authorized physical device.
- Use a qualified kernel revision and exact build configuration, and verify its interface compatibility with required vendor components.
- Author or obtain authorized hardware and service configuration. Preserve the device's boot integrity and access policy.
- Confirm the Android TV product feature set, display, graphics, audio, remote control/input, networking, storage and power management.
- Conduct hardware acceptance and verify a supported recovery path before releasing any installable image.

No factory device-tree dump, raw hardware address tables, recovery image, signing keys or proprietary firmware are part of this public tree.
