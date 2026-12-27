#
# Copyright (C) 2025 The Android Open Source Project
# Copyright (C) 2025 SebaUbuntu's TWRP device tree generator
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit some common TWRP stuff.
$(call inherit-product, vendor/twrp/config/common.mk)

DEVICE_PATH := device/nothing/FroggerPro

# Inherit from FroggerPro device
$(call inherit-product, $(DEVICE_PATH)/device.mk)

# Include TWRP configurations
$(call inherit-product, $(DEVICE_PATH)/twrp_config.mk)

PRODUCT_DEVICE := FroggerPro
PRODUCT_NAME := twrp_FroggerPro
PRODUCT_BRAND := Nothing
PRODUCT_MODEL := A069P
PRODUCT_MANUFACTURER := nothing

PRODUCT_GMS_CLIENTID_BASE := android-nothing

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="FroggerPro 17 CQ2A.260522.002-CP2A.260605.016 2610211625 dev-keys"

BUILD_FINGERPRINT := Nothing/FroggerPro/FroggerPro:17/CQ2A.260522.002-CP2A.260605.016/2610211625:user/release-keys
