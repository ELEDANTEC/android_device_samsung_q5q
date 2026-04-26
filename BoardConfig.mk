# BoardConfig.mk — config Halium autonome pour Galaxy Z Fold 5 (q5q / SM-F946B)
# Remplace le BoardConfig.mk LineageOS (trop de deps CAF/sm8550-common)
# Cible: mka hybris-boot uniquement

DEVICE_PATH := device/samsung/q5q

# Architecture ARM64
TARGET_ARCH         := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI      := arm64-v8a
TARGET_CPU_ABI2     :=
TARGET_CPU_VARIANT  := cortex-a55

TARGET_2ND_ARCH         := arm
TARGET_2ND_ARCH_VARIANT := armv8-2a
TARGET_2ND_CPU_ABI      := armeabi-v7a
TARGET_2ND_CPU_ABI2     := armeabi
TARGET_2ND_CPU_VARIANT  := cortex-a55

# Kernel — sources précompilées (on a déjà compilé le kernel séparément)
TARGET_PREBUILT_KERNEL := /mnt/halium/q5q/forks/android_kernel_samsung_sm8550/out/arch/arm64/boot/Image.gz
BOARD_KERNEL_IMAGE_NAME := Image.gz

# Boot image params — vérifiés par inspection du TWRP prebuilt serdeliuk (SRPVH05C001)
# Source : https://github.com/serdeliuk/android_device_samsung_q5q
BOARD_BOOT_HEADER_VERSION := 2
BOARD_KERNEL_BASE         := 0x00000000
BOARD_KERNEL_PAGESIZE     := 4096
BOARD_KERNEL_OFFSET       := 0x00008000
BOARD_RAMDISK_OFFSET      := 0x02000000
BOARD_KERNEL_TAGS_OFFSET  := 0x01e00000
BOARD_DTB_OFFSET          := 0x01f00000

# DTB — extrait du TWRP serdeliuk (DTB Samsung officiel pour q5q, sm8550/kalama)
# Source : https://github.com/serdeliuk/android_device_samsung_q5q (SRPVH05C001)
BOARD_INCLUDE_DTB_IN_BOOTIMG := true
TARGET_PREBUILT_DTB := device/samsung/q5q/prebuilt/dtb.img

# Cmdline Halium
BOARD_KERNEL_CMDLINE := androidboot.hardware=qcom androidboot.memcg=1 \
    androidboot.usbcontroller=a600000.dwc3 \
    printk.devkmsg=on \
    firmware_class.path=/vendor/firmware_mnt/image \
    console=tty0 \
    androidboot.selinux=permissive \
    androidboot.halium=1

# Boot image args — offsets + header v2 + board ID Samsung + DTB
BOARD_MKBOOTIMG_ARGS := --header_version $(BOARD_BOOT_HEADER_VERSION)
BOARD_MKBOOTIMG_ARGS += --kernel_offset $(BOARD_KERNEL_OFFSET)
BOARD_MKBOOTIMG_ARGS += --ramdisk_offset $(BOARD_RAMDISK_OFFSET)
BOARD_MKBOOTIMG_ARGS += --tags_offset $(BOARD_KERNEL_TAGS_OFFSET)
BOARD_MKBOOTIMG_ARGS += --dtb $(TARGET_PREBUILT_DTB)
BOARD_MKBOOTIMG_ARGS += --dtb_offset $(BOARD_DTB_OFFSET)
BOARD_MKBOOTIMG_ARGS += --board "SRPVH05C001"

# AVB désactivé (kernel non signé, bootloader unlocké)
BOARD_AVB_ENABLE := false

# Partitions minimales pour build boot image
BOARD_BOOTIMAGE_PARTITION_SIZE := 0x06000000
BOARD_FLASH_BLOCK_SIZE         := 131072

# Ramdisk Halium (pas de generic kernel image)
BOARD_USES_GENERIC_KERNEL_IMAGE := false
BOARD_INCLUDE_RECOVERY_DTBO     := false

# SELinux permissif (pas de sepolicy CAF nécessaire)
BOARD_SEPOLICY_DIRS :=
SYSTEM_EXT_PUBLIC_SEPOLICY_DIRS :=
SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS :=

# Pas de vendor overlay CAF
BOARD_VENDOR_KERNEL_MODULES :=

# Init partition (Halium n'utilise pas init_boot séparé)
BOARD_MOVE_GSI_AVB_KEYS_TO_VENDOR_BOOT := false

# OTA — pas utilisé pour Halium
TARGET_OTA_ASSERT_DEVICE := q5q

# Affichage
TARGET_SCREEN_DENSITY := 420

# Treble requis par AOSP
PRODUCT_FULL_TREBLE_OVERRIDE := true
BOARD_VNDK_VERSION := current
