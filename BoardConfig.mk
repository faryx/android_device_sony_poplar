#
# Copyright (C) 2017 The LineageOS Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

### INHERIT FROM YOSHINO-COMMON
include device/sony/yoshino-common/BoardConfigPlatform.mk
include vendor/sony/poplar/BoardConfigVendor.mk

DEVICE_PATH := device/sony/poplar

PRODUCT_PLATFORM := yoshino

### BOOTLOADER
# poplar = Xperia XZ1. G8341 (single SIM), G8342 (DSDS), SO-01K (KDDI).
ifeq ($(TARGET_PRODUCT),lineage_poplar_dsds)
    TARGET_BOOTLOADER_BOARD_NAME := G8342
else ifeq ($(TARGET_PRODUCT),lineage_poplar_kddi)
    TARGET_BOOTLOADER_BOARD_NAME := SO-01K
else
    TARGET_BOOTLOADER_BOARD_NAME := G8341
endif

### KERNEL
# A16 kernel: faryx/android_kernel_sony_msm8998 @ axion-a16-features.
# poplar defconfig is lineage-msm8998-yoshino-poplar_defconfig (verified present).
ifeq ($(TARGET_PRODUCT),lineage_poplar_dsds)
    TARGET_KERNEL_CONFIG := lineage-msm8998-yoshino-poplar_dsds_defconfig
else
    TARGET_KERNEL_CONFIG := lineage-msm8998-yoshino-poplar_defconfig
endif

BOARD_KERNEL_CMDLINE += androidboot.hardware=poplar

### PARTITIONS
# See also /proc/partitions on the device
BOARD_SYSTEMIMAGE_PARTITION_SIZE := 5242880000
BOARD_USERDATAIMAGE_PARTITION_SIZE := 23753875456
BOARD_VENDORIMAGE_PARTITION_SIZE := 1610612736

### DISPLAY
# Xperia XZ1: 1080x1920, 430 dpi (from A15 poplar tree)
TARGET_SCREEN_DENSITY := 430

### PROPS
# Add device-specific ones
TARGET_SYSTEM_PROP += $(DEVICE_PATH)/system.prop
TARGET_VENDOR_PROP += $(DEVICE_PATH)/vendor.prop

ifeq ($(WITH_SELINUX_COLLECT),true)
	TARGET_SYSTEM_PROP += $(DEVICE_PATH)/selinux_collect.prop
endif

# KernelSU Next Implementation
ifeq ($(WITH_KSU),true)
	TARGET_KERNEL_ADDITIONAL_FLAGS := \
		CONFIG_KSU=y
endif
