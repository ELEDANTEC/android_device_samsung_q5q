# halium_q5q.mk — produit Halium autonome pour Galaxy Z Fold 5
# Ne depend PAS de device.mk (trop de deps LineageOS/CAF)
# Produit minimal pour: mka hybris-boot

# Bases AOSP
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)

PRODUCT_NAME         := halium_q5q
PRODUCT_DEVICE       := q5q
PRODUCT_BRAND        := samsung
PRODUCT_MODEL        := SM-F946B
PRODUCT_MANUFACTURER := Samsung

# Architecture
TARGET_ARCH         := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI      := arm64-v8a
TARGET_CPU_VARIANT  := cortex-a55
TARGET_2ND_ARCH         := arm
TARGET_2ND_ARCH_VARIANT := armv8-2a
TARGET_2ND_CPU_ABI      := armeabi-v7a
TARGET_2ND_CPU_ABI2     := armeabi
TARGET_2ND_CPU_VARIANT  := cortex-a55

# Pas d'apps superflues
PRODUCT_PACKAGES :=
