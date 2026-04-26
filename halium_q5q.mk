#
# halium_q5q.mk — cible produit Halium / Ubuntu Touch pour Galaxy Z Fold 5
#
# À déposer dans : device/samsung/q5q/halium_q5q.mk
#
# Référencé depuis AndroidProducts.mk modifié (voir AndroidProducts-halium.mk.patch)
#
# Build avec :
#   source build/envsetup.sh
#   lunch halium_q5q-userdebug
#   mka hybris-boot
#

# === Hérite de la config Halium côté board ==================================
# Note : pour AOSP, le BoardConfig est piqué automatiquement quand on
# define PRODUCT_DEVICE et qu'il y a un BoardConfig.mk dans le device dir.
# Ici on veut overrider, donc on fait un trick (env-var-driven).

# === Hérite des bases AOSP ==================================================
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# === Hérite de la config device standard ====================================
$(call inherit-product, device/samsung/q5q/device.mk)

# === Overlay Halium pour ce device ==========================================
$(call inherit-product-if-exists, vendor/halium/devices/q5q/halium-overlay.mk)

# === Overrides spécifiques Halium ===========================================
PRODUCT_NAME    := halium_q5q
PRODUCT_DEVICE  := q5q
PRODUCT_BRAND   := samsung
PRODUCT_MODEL   := SM-F946B
PRODUCT_MANUFACTURER := Samsung

# Override BoardConfig vers BoardConfigHalium
TARGET_USE_HALIUM_BOARD_CONFIG := true

# Pas d'apps Android shipping
PRODUCT_REMOVE_PACKAGES += \
    SystemUI \
    Launcher3 \
    Launcher3QuickStep \
    SettingsProvider

# Halium init scripts
PRODUCT_PACKAGES += \
    init.halium.q5q.rc

# Pas de boot animation Android (Halium overlay décide)
PRODUCT_PACKAGES_DEBUG :=

# Marqueur dans build.prop
PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="halium_q5q-userdebug 15 HALIUM-15.0 q5q-halium-1 release-keys" \
    BuildFingerprint="halium/q5q/q5q:15/HALIUM-15.0/q5q-halium-1:userdebug/release-keys" \
    PRIVATE_BUILD_DESC="halium_q5q-userdebug 15 HALIUM-15.0 q5q-halium-1 release-keys"

# === Vendor (proprietary blobs) ============================================
# Hérité depuis vendor/samsung/q5q/q5q-vendor.mk via device.mk
