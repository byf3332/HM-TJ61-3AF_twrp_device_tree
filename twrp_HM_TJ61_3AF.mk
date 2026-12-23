#
# Copyright (C) 2026 The Android Open Source Project
# Copyright (C) 2026 SebaUbuntu's TWRP device tree generator
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit common TWRP configuration.
$(call inherit-product, vendor/twrp/config/common.mk)

# Inherit from HM-TJ61-3AF device
$(call inherit-product, device/hikmicro/HM-TJ61-3AF/device.mk)

PRODUCT_DEVICE := HM_TJ61_3AF
PRODUCT_NAME := twrp_HM_TJ61_3AF
PRODUCT_BRAND := HIKMICRO
PRODUCT_MODEL := HM-TJ61-3AF
PRODUCT_MANUFACTURER := hikmicro

PRODUCT_GMS_CLIENTID_BASE := android-hikmicro

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="full_pt1944_xwp_all7_rcx-user 11 RP1A.200720.011 1665685918 release-keys"

BUILD_FINGERPRINT := HIKMICRO/HM/HM-TJ61-3AF:11/RP1A.200720.011/1665685918:user/release-keys
