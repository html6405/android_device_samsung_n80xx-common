#
# Copyright (C) 2012 The CyanogenMod Project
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
#

LOCAL_PATH := device/samsung/n80xx-common

# Overlay
DEVICE_PACKAGE_OVERLAYS += $(LOCAL_PATH)/overlay

# Screen density
PRODUCT_AAPT_CONFIG := xlarge mdpi
PRODUCT_AAPT_PREF_CONFIG := mdpi

# Init files
PRODUCT_COPY_FILES += \
	$(LOCAL_PATH)/rootdir/fstab.n80xx:$(TARGET_COPY_OUT_VENDOR)/etc/fstab.smdk4x12 \
	$(LOCAL_PATH)/rootdir/fstab.n80xx:$(TARGET_COPY_OUT_RAMDISK)/fstab.smdk4x12 \
    $(LOCAL_PATH)/rootdir/ueventd.smdk4x12.rc:root/ueventd.smdk4x12.rc \
    $(LOCAL_PATH)/rootdir/ueventd.smdk4x12.rc:$(TARGET_COPY_OUT_VENDOR)/ueventd.rc\
    $(LOCAL_PATH)/rootdir/ueventd.smdk4x12.rc:recovery/root/ueventd.smdk4x12.rc \
    $(LOCAL_PATH)/rootdir/init.n80xx.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/hw/init.n80xx.rc \
    $(LOCAL_PATH)/rootdir/init.target.usb.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/hw/init.target.usb.rc \
    $(LOCAL_PATH)/configs/init.data-labels.rc:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/init/init.n80xx-labels.rc

# Audio
PRODUCT_COPY_FILES += \
	$(LOCAL_PATH)/configs/audio_policy_configuration.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio_policy_configuration.xml \
    $(LOCAL_PATH)/configs/tiny_hw.xml:vendor/etc/sound/n80xx

# Media
PRODUCT_COPY_FILES += \
	$(LOCAL_PATH)/configs/media_codecs_tablet.xml:vendor/etc/media_codecs.xml

# sec_keyboard
PRODUCT_PACKAGES += \
	sec_keyboard \
	libkeyutils

ifeq ($(TARGET_PRODUCT),lineage_n8020)
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/sec_keyboard_kill.sh:$(TARGET_COPY_OUT_SYSTEM_EXT)/bin/sec_keyboard_kill.sh
else
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/sec_keyboard_kill.sh:$(TARGET_COPY_OUT_VENDOR)/bin/sec_keyboard_kill.sh \
    $(LOCAL_PATH)/rootdir/init.n80xx-keyboard.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/init.n80xx-keyboard.rc
endif

# Proprietary blobs dependency on libstlport
PRODUCT_PACKAGES +=  libstlport

# Sensors
PRODUCT_PACKAGES += \
    sensors.smdk4x12

ifneq ($(TARGET_PRODUCT),lineage_n8020)
# Gps
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/gps.xml:vendor/etc/gps.xml

PRODUCT_PACKAGES += \
	gps.smdk4x12 \
	libgps_symbols
endif


# Product specific Packages
PRODUCT_PACKAGES += \
    tinyplay

# Camera
PRODUCT_PACKAGES += \
    camera.smdk4x12

# ConsumerIR
PRODUCT_PACKAGES += \
    consumerir.exynos4 \
    android.hardware.ir@1.0-impl \
    android.hardware.ir@1.0-service.samsung

PRODUCT_COPY_FILES += \
   	frameworks/native/data/etc/android.hardware.consumerir.xml:vendor/etc/permissions/android.hardware.consumerir.xml

# f2fs
PRODUCT_PACKAGES += \
	fsck.f2fs

# Double-tap wake
# Use the Android 14 HIDL Power HAL with the tablet's DT2W feature module.
PRODUCT_PACKAGES += power.n80xx
PRODUCT_VENDOR_PROPERTIES += ro.hardware.power=n80xx

# The Samsung XMM6262 compatibility properties belong to the N8000.
ifeq ($(TARGET_PRODUCT),lineage_n8000)
PRODUCT_PROPERTY_OVERRIDES += \
    ro.telephony.ril_class=SamsungExynos4RIL \
    ro.telephony.call_ring.multiple=false \
    ro.telephony.call_ring.delay=3000
endif

# These are the hardware-specific features
PRODUCT_COPY_FILES += \
	frameworks/native/data/etc/handheld_core_hardware.xml:vendor/etc/permissions/handheld_core_hardware.xml \
    frameworks/native/data/etc/tablet_core_hardware.xml:vendor/etc/permissions/tablet_core_hardware.xml


# Advertise telephony only on cellular variants.
ifneq ($(filter lineage_n8000 lineage_n8020,$(TARGET_PRODUCT)),)
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.telephony.gsm.xml:vendor/etc/permissions/android.hardware.telephony.gsm.xml
endif

# Set product characteristic to tablet, needed for some ui elements
PRODUCT_CHARACTERISTICS := tablet

$(call inherit-product, frameworks/native/build/tablet-10in-xhdpi-2048-dalvik-heap.mk)

$(call inherit-product, device/samsung/n80xx-common/vendor_compat.mk)

ifneq ($(TARGET_PRODUCT),lineage_n8020)
PRODUCT_PACKAGES += n80xx_glgps_compat
endif

# N80xx family logo profiles, including N8020.
ifneq ($(filter lineage_n8000 lineage_n8010 lineage_n8020,$(TARGET_PRODUCT)),)
PRODUCT_COPY_FILES += \
    device/samsung/smdk4412-common/configs/param-logo.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/param.rc \
    device/samsung/smdk4412-common/configs/param-logo.sh:$(TARGET_COPY_OUT_VENDOR)/bin/param.sh \
    device/samsung/n80xx-common/configs/param-logo-profile.sh:$(TARGET_COPY_OUT_VENDOR)/etc/param-logo-profile.sh
endif
