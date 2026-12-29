$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/languages_full.mk)

# Inherit device configuration
$(call inherit-product, device/sony/poplar/device.mk)

# Product API level
$(call inherit-product, $(SRC_TARGET_DIR)/product/product_launched_with_o.mk)

### BOOTANIMATION
TARGET_BOOT_ANIMATION_RES := 1080
TARGET_SCREEN_HEIGHT := 1920
TARGET_SCREEN_WIDTH := 1080

### ARROWOS-HK EXT
DEVICE_MAINTAINER := faryx
DEVICE_MAINTAINER_LINK := https://t.me/labubuwashere

$(call inherit-product, vendor/arrow/config/common.mk)
$(call inherit-product-if-exists, vendor/arrow-priv/keys/keys.mk)

## Device identifier. This must come after all inclusions
PRODUCT_NAME := arrow_poplar
PRODUCT_DEVICE := poplar
PRODUCT_BRAND := Sony
PRODUCT_MODEL := G8341
PRODUCT_MANUFACTURER := Sony
