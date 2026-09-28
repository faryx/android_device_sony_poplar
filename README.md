Device configuration for Sony Xperia XZ1 (poplar)
=================================================

Description
-----------

This repository is for Android 16 / LineageOS 23.2 on Sony Xperia XZ1 (poplar).

It was ported from the A16 lilac (Xperia XZ1 Compact) device tree, with all
poplar-specific values derived from the A15 poplar tree.

Hardware
--------

| Feature        | poplar (XZ1)              |
|----------------|---------------------------|
| SoC            | Qualcomm Snapdragon 835 (msm8998) |
| Display        | 5.2" 1080x1920, 430 dpi   |
| NFC            | NXP pn553                 |
| Models         | G8341 (SS), G8342 (DSDS), G8343, SO-01K (KDDI) |

How to build
------------

* Make a workspace:

        mkdir -p ~/lineageos
        cd ~/lineageos

* Initialize the repo (Android 16 / LineageOS 23.2):

        repo init -u https://github.com/LineageOS/android.git -b lineage-23.2

* Create a local manifest (kernel + yoshino-common + poplar):

        vim .repo/local_manifests/roomservice.xml

        <?xml version="1.0" encoding="UTF-8"?>
        <manifest>
            <!-- SONY -->
            <project name="android_kernel_sony_msm8998" path="kernel/sony/msm8998" remote="github" revision="axion-a16-features" />
            <project name="android_device_sony_yoshino-common" path="device/sony/yoshino-common" remote="github" revision="lineage-23.2-preview" />
            <project name="android_device_sony_poplar" path="device/sony/poplar" remote="github" revision="lineage-23.2" />

            <!-- blobs -->
            <project name="android_vendor_sony_yoshino-common" path="vendor/sony/yoshino-common" remote="github" revision="lineage-23.2-preview" />
            <project name="android_vendor_sony_poplar" path="vendor/sony/poplar" remote="github" revision="lineage-23.2" />
        </manifest>

* Sync the repo:

        repo sync

* Extract proprietary blobs from a stock G8342 dump (47.2.A.11.228):

        ./extract-files.sh

* Setup the environment and build:

        source build/envsetup.sh
        lunch lineage_poplar-userdebug
        make -j$(nproc) bacon
