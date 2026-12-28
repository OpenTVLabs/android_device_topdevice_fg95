# FG95 board reference

The project targets TDTV50BS06U / EL.MT9602-FG95, MediaTek M7332, ARM32, Android 11, API level 30 and VNDK 30. The kernel source tree is maintained separately.

## Logical layout

| Component | Reference value |
| --- | ---: |
| System (ext4) | 1464733696 bytes |
| Vendor (ext4) | 249065472 bytes |
| Super | 2225078272 bytes |
| OEM group | 2220883968 bytes |

The original logical partition metadata contains system and vendor; product and system_ext are embedded within system. These sizes are reference build limits, not a physical partition rewrite recipe.

The Binder ABI and ARM userspace architecture are separate. The source configuration uses ARM32 with the Android 11 Binder wire format. CPU tuning remains generic until independently qualified.

## Remaining work

- Confirm the exact configuration and module interface of the kernel currently running on the board.
- Qualify kernel integration with the Android build toolchain.
- Integrate the actual vendor HAL, VINTF and service components into a separately generated vendor image.
- Complete boot and recovery packaging only after the board-specific parameters are verified.
- Validate TV services, audio, video, inputs, network and power behavior.
