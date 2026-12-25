#
# Copyright (C) 2026 The Android Open Source Project
# Copyright (C) 2026 SebaUbuntu's TWRP device tree generator
#
# SPDX-License-Identifier: Apache-2.0
#

LOCAL_PATH := device/hikmicro/HM-TJ61-3AF
PRODUCT_SOONG_NAMESPACES += $(LOCAL_PATH)
PRODUCT_COPY_FILES += $(LOCAL_PATH)/prebuilt/dtb.img:dtb.img
PRODUCT_COPY_FILES += $(LOCAL_PATH)/recovery.fstab:recovery/root/system/etc/twrp.fstab
PRODUCT_COPY_FILES += $(LOCAL_PATH)/recovery-bcb.fstab:recovery/root/fstab.mt6762

# Stock fs_mgr table used both by recovery and by normal first-stage init.
PRODUCT_COPY_FILES += $(LOCAL_PATH)/recovery-bcb.fstab:recovery/root/first_stage_ramdisk/fstab.mt6762
PRODUCT_COPY_FILES += $(LOCAL_PATH)/recovery-bcb.fstab:recovery/root/first_stage_ramdisk/fstab.mt6765
PRODUCT_SHIPPING_API_LEVEL := 30

# Recovery mounts userdata itself, so Android init does not create this keyring.
PRODUCT_PACKAGES += hm_fscrypt_keyring

# A/B
AB_OTA_POSTINSTALL_CONFIG += \
    RUN_POSTINSTALL_system=true \
    POSTINSTALL_PATH_system=system/bin/otapreopt_script \
    FILESYSTEM_TYPE_system=ext4 \
    POSTINSTALL_OPTIONAL_system=true

# Boot control HAL
PRODUCT_PACKAGES += \
    android.hardware.boot@1.0-impl-1.1-mtkimpl \
    mtk_plpath_utils

PRODUCT_PACKAGES += \
    otapreopt_script \
    cppreopts.sh \
    update_engine \
    update_verifier \
    update_engine_sideload

PRODUCT_PROPERTY_OVERRIDES += \
    ro.vendor.build.security_patch=2021-10-05
