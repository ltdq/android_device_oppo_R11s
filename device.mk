# SPDX-License-Identifier: Apache-2.0

DEVICE_PATH := device/oppo/R11s

include device/oppo/sdm660-common/common.mk

$(call inherit-product-if-exists, vendor/oppo/R11s/R11s-vendor.mk)
