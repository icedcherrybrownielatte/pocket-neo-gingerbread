# Gingerbread (CyanogenMod 7.2, Android 2.3.7) for the Galaxy Pocket Neo (GT-S5310, "corsica")

Status: **built, not tested on a phone.** Nobody has booted this yet. Expect to debug.

## What's here

| File | What it is |
|---|---|
| `cm7-gingerbread-pocketneo-twrp.zip` | Flashable zip for TWRP. Formats /system (mmcblk0p9), writes system, writes boot.img to mmcblk0p5. No device check, does not touch recovery. Not signed. |
| `cm7-gingerbread-pocketneo-odin.tar.md5` | Odin tar with `boot.img` + `system.img` (sparse ext4). Put in AP/PDA. The partition names the S5310 bootloader expects are not confirmed. |
| `boot.img` | Kernel + Gingerbread ramdisk. base 0x82000000, pagesize 4096, kernel 0x82008000, ramdisk 0x83000000, tags 0x82000100 |
| `system.img` | Android sparse ext4, 350 MB filesystem (CM7 uses about 70 MB) |
| `kernel/zImage` | Samsung GT-S5310L JB kernel 3.0.15, defconfig `bcm21654_rhea_ss_corsicass_rev00_defconfig`, built with gcc 4.6.3 |
| `kernel/dhd.ko` | Broadcom Wi-Fi driver module (also inside system at /system/lib/modules) |
| `kernel/kernel.config` | The .config used |
| `source/device_samsung_corsica/` | The Gingerbread device tree I wrote for this phone |
| `source/patches/` | Small changes to CM7 (see below) |
| `source/scripts/` | Docker files and build scripts to rebuild everything |

## Closed / proprietary files

**None.** Everything here was built from open source: Samsung's GPL kernel release and CyanogenMod 7 (Apache/GPL). No Samsung or Broadcom binaries from stock firmware are included, so the whole folder is fine for a public repo. (Rom Manager, which CM7 normally bundles, was left out because it is closed.)

## How to flash (TWRP way, recommended)

1. Make a full backup in TWRP first, **especially EFS** (IMEI lives there).
2. Wipe Data, Cache and Dalvik (Jelly Bean data will not work on Gingerbread).
3. Install `cm7-gingerbread-pocketneo-twrp.zip`. If TWRP complains about the signature, untick zip signature check.
4. Reboot. First boot can take several minutes on software rendering.

Odin way: put the .tar.md5 in AP/PDA, untick Auto Reboot, flash, then boot to recovery and factory reset before the first boot.

To go back: restore the TWRP backup, or flash stock S5310 firmware with Odin.

## Debugging if it doesn't show anything

adb is on at boot with root (ro.secure=0), USB functions mass_storage,adb (Samsung VID 04e8 PID 685e).
`adb shell dmesg`, `adb logcat`, `adb shell cat /proc/last_kmsg` (after a reboot) are the first things to look at.

## What should work vs. what won't

Likely or hopefully working: kernel boot, adb, touchscreen (cyttsp4), hardware keys, microSD (vold), display via **software rendering** (libagl on the framebuffer).

Known not working:
- **GPU acceleration**: no VideoCore IV driver exists for Gingerbread. The Jelly Bean Broadcom GL libraries won't load on 2.3. Everything is drawn by the CPU, so it will be slow.
- **Calls/SMS/data (RIL)**: no Gingerbread RIL for this Broadcom modem.
- **Sound**: generic stub audio (silent). Kernel has ALSA (caph); a Gingerbread ALSA audio HAL could be tried next.
- **Wi-Fi**: dhd.ko is built, but the firmware/nvram files are closed and not included, and Gingerbread's Wi-Fi config for it isn't done.
- **Bluetooth, camera, sensors, GPS**: off/stubbed.

Unsure:
- Screen colours: the panel is 32-bit with red at bit 16, so I patched gralloc to use BGRA. If red and blue look swapped, that guess is wrong.
- Partition numbers come from community CM12 trees for corsica: boot p5, recovery p6, cache p8, system p9, data p12, efs p3.
- Kernel cmdline is the stock defconfig's (mem=456M, pmem=24M@0x9E800000). If the phone is a 768 MB variant, mem= may need raising.

## Source used

- Kernel: Samsung open-source GT-S5310L (Jelly Bean) release, mirrored at github.com/MLXProjects/samsung-opensource (branch GT-S5310L_JB)
- Android: CyanogenMod 7 `gingerbread` branch from github.com/CyanogenMod (Google's AOSP server was unreachable from the build machine)
- Partition layout and key layouts: github.com/happyhere/android_device_samsung_corsica (cm12)

## Patches to CM7 (source/patches)

- hardware/libhardware: gralloc reports BGRA_8888 when the framebuffer has red at bit 16
- build: userdebug builds get ro.secure=0 (root adb for bring-up)
- vendor/cyanogen: add cyanogen_corsica product; drop Rom Manager
- packages/apps/FileManager: ProGuard off (it failed to build)
- frameworks/base: layoutlib (an SDK tool) disabled, it doesn't build with this tree

## Rebuild

See source/scripts. Kernel builds in an Ubuntu 12.04 container (gcc-arm-linux-gnueabi 4.6). Android builds in an Ubuntu 10.04 container (OpenJDK 6, gcc 4.4): `lunch cyanogen_corsica-userdebug && make otapackage`.

## Checksums (sha256)

```
9096689a41afbaa59ffb4391fbbad2252794ebe0e09c4de5e0b42f56c0e2eaf9  boot.img
ad29fd75d1a0632acebf8106ea1a6290836693da188d44c4937f41bc4e2c6db7  system.img
1f45b20d1c3346852ac5149b2c9b67b11ae583c01300b5c1f5aad33b07556ecb  cm7-gingerbread-pocketneo-twrp.zip
09786e3fd5b7053053001e745cadc8c65c1aa5313a506f6986cb486cd72693ef  cm7-gingerbread-pocketneo-odin.tar.md5
779126238280052e26a149c8804b5324382c2d5e1b4dbec96c26c5e8d96cdd7d  kernel/zImage
96815542d6995ff371ed34cb40ea71bf779022765bd61b6a991f4c59368244cc  kernel/dhd.ko
```
