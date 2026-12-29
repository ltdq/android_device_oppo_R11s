# SPDX-License-Identifier: Apache-2.0

DEVICE_PATH := device/oppo/R11s

include device/oppo/sdm660-common/common.mk

$(call inherit-product-if-exists, vendor/oppo/R11s/R11s-vendor.mk)

# Both R11s projects use the OLED high brightness mode.
$(call soong_config_set_bool,livedisplay_sysfs,enable_se,true)
PRODUCT_PACKAGES += vendor.lineage.livedisplay-service.sysfs

# Overlays
DEVICE_PACKAGE_OVERLAYS += $(DEVICE_PATH)/overlay
PRODUCT_PACKAGES += FrameworkResOverlay17021
