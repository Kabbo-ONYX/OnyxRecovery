$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, vendor/twrp/config/common.mk)
$(call inherit-product, device/samsung/r860/device.mk)

PRODUCT_NAME := twrp_r860
PRODUCT_DEVICE := r860
PRODUCT_BRAND := samsung
PRODUCT_MODEL := Galaxy Watch 4
PRODUCT_MANUFACTURER := samsung