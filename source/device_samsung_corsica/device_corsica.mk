$(call inherit-product, $(SRC_TARGET_DIR)/product/languages_full.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base.mk)

DEVICE_PACKAGE_OVERLAYS += device/samsung/corsica/overlay

PRODUCT_COPY_FILES += \
    device/samsung/corsica/kernel:kernel \
    device/samsung/corsica/init.rhea_ss_corsicass.rc:root/init.rhea_ss_corsicass.rc \
    device/samsung/corsica/ueventd.rhea_ss_corsicass.rc:root/ueventd.rhea_ss_corsicass.rc \
    device/samsung/corsica/vold.fstab:system/etc/vold.fstab \
    device/samsung/corsica/prebuilt/modules/dhd.ko:system/lib/modules/dhd.ko \
    device/samsung/corsica/keylayout/samsung-keypad.kl:system/usr/keylayout/samsung-keypad.kl \
    device/samsung/corsica/keylayout/gpio-keys.kl:system/usr/keylayout/gpio-keys.kl \
    device/samsung/corsica/keylayout/bcm_keypad_v2.kl:system/usr/keylayout/bcm_keypad_v2.kl \
    device/samsung/corsica/keylayout/bcm_headset.kl:system/usr/keylayout/bcm_headset.kl \
    device/samsung/corsica/keylayout/cyttsp4_btn.kl:system/usr/keylayout/cyttsp4_btn.kl \
    frameworks/base/data/etc/android.hardware.touchscreen.multitouch.xml:system/etc/permissions/android.hardware.touchscreen.multitouch.xml \
    frameworks/base/data/etc/android.hardware.telephony.gsm.xml:system/etc/permissions/android.hardware.telephony.gsm.xml

PRODUCT_PACKAGES += \
    gralloc.default \
    copybit.default \
    lights.default \
    sensors.default \
    make_ext4fs \
    e2fsck \
    setup_fs

# 240x320, 3.0in screen
PRODUCT_PROPERTY_OVERRIDES += \
    ro.sf.lcd_density=120 \
    dalvik.vm.heapsize=32m \
    ro.config.low_ram=true \
    debug.sf.hw=0 \
    persist.sys.usb.config=mass_storage,adb \
    ro.secure=0 \
    ro.debuggable=1 \
    persist.service.adb.enable=1 \
    wifi.interface=wlan0

PRODUCT_LOCALES := en_US ldpi mdpi
PRODUCT_NAME := full_corsica
PRODUCT_DEVICE := corsica
PRODUCT_BRAND := samsung
PRODUCT_MANUFACTURER := samsung
PRODUCT_MODEL := GT-S5310
