# OnyxRecovery - device.mk for SM-R860
# Galaxy Watch 4 40mm Bluetooth

LOCAL_PATH := device/samsung/r860

# API level - Wear OS 3.5 / 【entity-Android¦canonical_name=Android】 11 base for Watch 4
PRODUCT_SHIPPING_API_LEVEL := 30

# Enable project quotas and casefolding for emulated storage
$(call inherit-product, $(SRC_TARGET_DIR)/product/emulated_storage.mk)

# Recovery - Core
PRODUCT_PACKAGES += \
    charger_res_images \
    charger

# Health HAL - needed for recovery to not crash on sensors
PRODUCT_PACKAGES += \
    android.hardware.health@2.1-impl \
    android.hardware.health@2.1-service

# Fastbootd - for Watch 4 download mode fallback
PRODUCT_PACKAGES += \
    fastbootd

# OnyxRecovery extra tools
PRODUCT_PACKAGES += \
    tzdata \
    e2fsck \
    mke2fs \
    tune2fs \
    resize2fs

# Copy fstab + init files
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/recovery.fstab:recovery/root/system/etc/recovery.fstab \
    $(LOCAL_PATH)/init.recovery.r860.rc:recovery/root/init.recovery.r860.rc

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH)

# Inherit common
$(call inherit-product, device/samsung/r860/BoardConfigCommon.mk)

# Device identifier - this is what shows in 【entity-TWRP¦canonical_name=TWRP】
PRODUCT_DEVICE := r860
PRODUCT_NAME := twrp_r860
PRODUCT_BRAND := samsung
PRODUCT_MODEL := SM-R860
PRODUCT_MANUFACTURER := samsung

PRODUCT_PROPERTY_OVERRIDES += \
    ro.adb.secure=1 \
    ro.debuggable=1 \
    persist.sys.usb.config=adb