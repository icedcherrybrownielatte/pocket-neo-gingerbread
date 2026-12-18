# Samsung Galaxy Pocket Neo (GT-S5310 / corsica), Broadcom BCM21654 "Rhea"
# Gingerbread (CyanogenMod 7) bring-up config. Software rendering only.

TARGET_NO_BOOTLOADER := true
TARGET_NO_RADIOIMAGE := true
TARGET_BOARD_PLATFORM := rhea
TARGET_BOOTLOADER_BOARD_NAME := rhea_ss_corsicass

TARGET_ARCH_VARIANT := armv7-a-neon
TARGET_CPU_ABI := armeabi-v7a
TARGET_CPU_ABI2 := armeabi
ARCH_ARM_HAVE_TLS_REGISTER := true
TARGET_GLOBAL_CFLAGS += -mtune=cortex-a9 -mfloat-abi=softfp -mfpu=neon
TARGET_GLOBAL_CPPFLAGS += -mtune=cortex-a9 -mfloat-abi=softfp -mfpu=neon

# Kernel (Samsung GT-S5310L JB source, 3.0.15, built separately)
TARGET_PREBUILT_KERNEL := device/samsung/corsica/kernel
BOARD_KERNEL_BASE := 0x82000000
BOARD_KERNEL_PAGESIZE := 4096
BOARD_KERNEL_CMDLINE := console=ttyS0,115200n8 mem=456M gpt v3d_mem=67108864 pmem=24M@0x9E800000 androidboot.console=ttyS0

# Partitions (eMMC: boot=p5 recovery=p6 cache=p8 system=p9 data=p12)
TARGET_USERIMAGES_USE_EXT4 := true
BOARD_BOOTIMAGE_PARTITION_SIZE := 0x00800000
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 0x00800000
BOARD_SYSTEMIMAGE_PARTITION_SIZE := 367001600
BOARD_USERDATAIMAGE_PARTITION_SIZE := 209715200
BOARD_FLASH_BLOCK_SIZE := 4096
BOARD_HAS_LARGE_FILESYSTEM := true

# Graphics: no Gingerbread driver for VideoCore IV; use the software
# renderer (libagl) on the framebuffer through the generic gralloc.

# Hardware we can't drive yet on Gingerbread
USE_CAMERA_STUB := true
BOARD_USES_GENERIC_AUDIO := true
BOARD_HAVE_BLUETOOTH := false
BOARD_USES_HGL := false

# Recovery
BOARD_LDPI_RECOVERY := true
BOARD_HAS_NO_SELECT_BUTTON := true
