#
# BoardConfigHalium.mk — overrides pour build Halium / Ubuntu Touch
#
# À déposer dans : device/samsung/q5q/BoardConfigHalium.mk
#
# Inclus depuis halium_q5q.mk via :
#   include device/samsung/q5q/BoardConfigHalium.mk
#

# === Hérite de la config standard ===========================================
include device/samsung/q5q/BoardConfig.mk

# === Cmdline Halium =========================================================
# La cmdline est concaténée par CONFIG_CMDLINE_EXTEND=y dans le kernel,
# mais on l'écrit aussi dans le boot.img par sécurité.
BOARD_KERNEL_CMDLINE := \
    androidboot.hardware=qcom \
    androidboot.memcg=1 \
    androidboot.usbcontroller=a600000.dwc3 \
    printk.devkmsg=on \
    firmware_class.path=/vendor/firmware_mnt/image \
    video=vfb:640x400,bpp=32,memsize=3072000 \
    console=tty0 \
    androidboot.selinux=permissive \
    androidboot.veritymode=disabled \
    androidboot.halium=1

# === AVB (Verified Boot) ====================================================
# On désactive AVB pour pouvoir flasher un kernel non signé.
# Cette modification n'a d'effet que si le bootloader est unlocké,
# ce qui est notre cas.
BOARD_AVB_ENABLE := false

# === Recovery / Ramdisk =====================================================
# Halium-init remplace l'init Android. On fournit un ramdisk Halium
# au lieu du init_boot générique.
BOARD_USES_GENERIC_KERNEL_IMAGE := false
BOARD_INCLUDE_RECOVERY_DTBO := false

# Le ramdisk Halium est produit par hybris-boot, on lui dit où est la
# source de l'init :
BOARD_HALIUM_RAMDISK := true

# === Désactive le packaging dm-verity ======================================
PRODUCT_SUPPORTS_VERITY := false
PRODUCT_SUPPORTS_VERITY_FEC := false
TARGET_BUILD_VARIANT := userdebug

# === Désactive les services non pertinents pour UT =========================
# (on garde le service Samsung foldable touch pour réutilisation HAL,
#  mais on désactive ce qui est purement Android-side)
HALIUM_DISABLE_PACKAGES := \
    SystemUI \
    Launcher3QuickStep \
    SettingsProvider

# === Garder les modules kernel essentiels ==================================
# Halium charge ses modules via /vendor/lib/modules.
# La liste de modules.load.vendor_boot reste valide.

# === Marqueur ================================================================
TARGET_HALIUM := true
