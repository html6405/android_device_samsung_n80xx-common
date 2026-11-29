# Copyright (C) 2026 The LineageOS Project
# SPDX-License-Identifier: Apache-2.0

_n80xx_vendor_compat_local_path := $(LOCAL_PATH)
LOCAL_PATH := vendor/samsung/n80xx
include vendor/samsung/n80xx/n80xx-vendor.mk
ifeq ($(TARGET_PRODUCT),lineage_n8020)
# The generated Qualcomm RIL is selected by the device vendor wrapper.
PRODUCT_COPY_FILES := $(filter-out %:vendor/lib/libsec-ril.so %:vendor/lib/libcutils-v29.so,$(PRODUCT_COPY_FILES))
endif
ifneq ($(TARGET_PRODUCT),lineage_n8020)
PRODUCT_COPY_FILES := $(filter-out %:vendor/bin/glgps,$(PRODUCT_COPY_FILES))
endif
LOCAL_PATH := $(_n80xx_vendor_compat_local_path)
_n80xx_vendor_compat_local_path :=
