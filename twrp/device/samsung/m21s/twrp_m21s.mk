# Inherit base AOSP telephony product
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/emulated_storage.mk)

# Inherit TWRP configuration
$(call inherit-product, vendor/twrp/config/common.mk)

# Inherit device configuration
$(call inherit-product, device/samsung/m21s/device.mk)

# Galaxy M21s (Brazil/ZTO) is a regional rebrand of SM-F415F (Galaxy F41)
PRODUCT_DEVICE := m21s
PRODUCT_NAME := twrp_m21s
PRODUCT_BRAND := samsung
PRODUCT_MODEL := SM-F415F
PRODUCT_MANUFACTURER := samsung
PRODUCT_GMS_CLIENTID_BASE := android-samsung-ss

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="f41dd-user 12 SP1A.210812.016 F415FXXS2CVK1 release-keys"

BUILD_FINGERPRINT := samsung/f41dd/f41:12/SP1A.210812.016/F415FXXS2CVK1:user/release-keys
