$(call inherit-product, device/samsung/corsica/device_corsica.mk)
$(call inherit-product, vendor/cyanogen/products/common_full_no_themes.mk)
$(call inherit-product, vendor/cyanogen/products/gsm.mk)

PRODUCT_NAME := cyanogen_corsica
PRODUCT_BRAND := samsung
PRODUCT_DEVICE := corsica
PRODUCT_MODEL := GT-S5310
PRODUCT_MANUFACTURER := samsung

PRODUCT_LOCALES += ldpi mdpi
PRODUCT_PACKAGE_OVERLAYS += vendor/cyanogen/overlay/ldpi
PRODUCT_COPY_FILES += \
    vendor/cyanogen/prebuilt/ldpi/media/bootanimation.zip:system/media/bootanimation.zip

PRODUCT_RELEASE_NAME := PocketNeo
PRODUCT_VERSION_DEVICE_SPECIFIC :=
-include vendor/cyanogen/products/common_versions.mk
