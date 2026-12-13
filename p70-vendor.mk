$(call inherit-product, vendor/lenovo/p70/p70-vendor-blobs.mk)

PRODUCT_PACKAGES += \
    libmtkcamera_client \
    libdpframework \
    librilmtk \
    mtk-ril \
    libui_ext \
    libion_mtk \
    libnvram
