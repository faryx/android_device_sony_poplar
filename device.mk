### PLATFORM
$(call inherit-product, device/sony/yoshino-common/platform.mk)
### PROPRIETARY VENDOR FILES
$(call inherit-product, vendor/sony/poplar/poplar-vendor.mk)

ifeq ($(WITH_FDROID),true)
$(call inherit-product, vendor/fdroid/fdroid-vendor.mk)
endif
ifeq ($(WITH_MICROG),true)
$(call inherit-product, vendor/microg/microg-vendor.mk)
endif

DEVICE_PATH := device/sony/poplar

# Soong
PRODUCT_SOONG_NAMESPACES += \
    $(DEVICE_PATH)

# Device uses high-density artwork where available
PRODUCT_AAPT_CONFIG := normal
PRODUCT_AAPT_PREBUILT_DPI := xxhdpi xhdpi hdpi
PRODUCT_AAPT_PREF_CONFIG := xxhdpi
PRODUCT_SHIPPING_API_LEVEL := 27

# 復活 ConfigStore 服務
PRODUCT_PACKAGES += \
    android.hardware.configstore@1.1-service\
    android.hardware.graphics.allocator@2.0-service \
    android.hardware.graphics.composer@2.1-service \
    android.hardware.graphics.mapper@2.0-impl-2.1 \

PRODUCT_PACKAGES += \
    com.sony.device \
    com.sonymobile.album \
    com.sonymobile.album.internal \
    com.sony.device.xml \
    com.sonymobile.album.xml \
    com.sonymobile.album.internal.xml \
    privapp-permissions-sony.xml

DEVICE_PACKAGE_OVERLAYS += \
    $(DEVICE_PATH)/overlay

PRODUCT_ENFORCE_RRO_EXCLUDED_OVERLAYS += \
    device/sony/poplar/overlay/packages/apps/Settings\
    device/sony/yoshino-common/overlay/frameworks/base/packages/SystemUI\
    device/sony/poplar/overlay/packages/apps/SettingsGoogle

### POWER
TARGET_USE_CUSTOM_POWERHINT := true

include $(DEVICE_PATH)/device/*.mk

PRODUCT_OTA_ENFORCE_VINTF_KERNEL_REQUIREMENTS := false
OVERRIDE_ENABLE_UFFD_GC := false

PRODUCT_COPY_FILES += \
    device/sony/poplar/rootdir/etc/init.poplar-secd-override.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/init.poplar-secd-override.rc \
    device/sony/poplar/rootdir/etc/init.poplar-cpuset.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/init.poplar-cpuset.rc \
    device/sony/poplar/rootdir/bin/init.poplar-cpuset.sh:$(TARGET_COPY_OUT_VENDOR)/bin/init.poplar-cpuset.sh

PRODUCT_ADB_KEYS := device/sony/poplar/adb_keys

# NOTE: the upstream lilac updater URI is maintainer-specific. Kept as-is shape;
# point it at a poplar release feed once one exists.
PRODUCT_PRODUCT_PROPERTIES += \
    lineage.updater.uri=https://raw.githubusercontent.com/sunplex07/lineageos-lilac-releases/main/{device}.json

PRODUCT_PACKAGES += \
    DeskClockWidgetColorFix

PRODUCT_COPY_FILES += \
    device/sony/poplar/fonts/fonts_customization.xml:$(TARGET_COPY_OUT_PRODUCT)/etc/fonts_customization.xml
