# realme C35 (RMX3511)

Device tree for **crDroid 13 / Android 17** on the realme C35. The phone uses the
Unisoc T616 (`ums9230_nico`), Mali-G57 MC1, and dynamic partitions with Virtual A/B.
The tree is based on stock realme UI 4.0 firmware **13.F.54 Global**.

## Sources

- `17.0` is the Android 17 branch. `16.0` is the Android 16 branch.
- Android 17 uses the [kernel](https://github.com/GADGETN1K/android_kernel_realme_RMX3511/tree/17.0)
  and [vendor](https://github.com/GADGETN1K/proprietary_vendor_realme_RMX3511/tree/17.0)
  trees on `17.0`.
- The default Android 17 kernel is Linux 5.4.302 without built-in root.
  [`17.0-ksun`](https://github.com/GADGETN1K/android_kernel_realme_RMX3511/tree/17.0-ksun)
  is the optional KernelSU Next variant.

## Build

In a synced crDroid 17.0 source tree:

```bash
source build/envsetup.sh
breakfast RMX3511
m bacon
```

`envsetup.sh` applies the device's [source patches](patches/README.md).
The OTA ZIP is written to `out/target/product/RMX3511/`.

Android 17 boots with SELinux enforcing. Camera, video recording, media playback,
Wi-Fi, and Bluetooth audio have been tested. IMS (VoLTE and VoWiFi) is a known
limitation.

See the [kernel notes](docs/kernel.md), [partition layout](docs/partitions.md),
and [stock vs. source components](docs/oss.md) for implementation details.
