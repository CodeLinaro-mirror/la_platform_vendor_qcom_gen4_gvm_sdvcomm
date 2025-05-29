# Inherit from the base product
#$(call inherit-product, device/qcom/gen4_gvm/gen4_gvm.mk)
include device/qcom/gen4_gvm/gen4_gvm.mk
TARGET_BOARD_DERIVATIVE_SUFFIX := _sdvcomm

TARGET_BASE_PRODUCT := gen4_gvm

PRODUCT_NAME := gen4_gvm_sdvcomm
PRODUCT_DEVICE := gen4_gvm_sdvcomm
PRODUCT_BRAND := qti
PRODUCT_MODEL := gen4_gvm_sdvcomm for arm64

#TARGET_USES_GAS := false
# Change Kernel modules install path
KERNEL_MODULES_INSTALL := dlkm
KERNEL_MODULES_OUT := out/target/product/$(PRODUCT_DEVICE)/$(KERNEL_MODULES_INSTALL)/lib/modules

# TARGET_KERNEL_VERSION := 5.15
# TARGET_HAS_GENERIC_KERNEL_HEADERS := true
# Set the system.prop files to that of the inherited product plus the new product. Alternatively, the system.prop file can be copied over

#Customization Variables
TARGET_ENABLE_AIS_CUST    := true
TARGET_ENABLE_AIS_CUST_RN := true

# Enable device specific rro
PRODUCT_PACKAGES += FrameworksResAutoTarget_Vendor_cdc
PRODUCT_PACKAGES += CarServiceResAutoTarget_Vendor_cdc
DISABLE_MUMD := true
