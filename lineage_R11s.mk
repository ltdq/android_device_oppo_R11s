# SPDX-License-Identifier: Apache-2.0

$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)
$(call inherit-product, device/oppo/R11s/device.mk)

PRODUCT_DEVICE := R11s
PRODUCT_NAME := lineage_R11s
PRODUCT_BRAND := OPPO
PRODUCT_MODEL := OPPO R11s
PRODUCT_MANUFACTURER := OPPO
