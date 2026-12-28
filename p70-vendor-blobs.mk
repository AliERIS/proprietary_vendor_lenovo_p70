define find-copy-files
$(sort $(shell find $(2) -name "$(1)" -type f | grep -v -E "~|/(AVRCP\.kl|badblocks|bt_did\.conf|bt_stack\.conf|clatd\.conf|manifest\.xml|tzdata|RFFspeed_501\.bmd|RFFstd_501\.bmd|(libmtkcamera_client|libdpframework|librilmtk|mtk-ril|libui_ext|libion_mtk|libnvram|libfs_mgr|audio_policy\.stub|libGLES_android|libdrmclearkeyplugin|libmockdrmcryptoplugin|libnfc_ndef)\.so)$$" | $(SED_EXTENDED) "s:($(2)/?(.*)):\\1\\:$(3)/\\2:" | sed "s://:/:g"))
endef

PRODUCT_COPY_FILES += $(call find-copy-files,*,vendor/lenovo/p70/proprietary/bin,system/bin)

PRODUCT_COPY_FILES += $(call find-copy-files,*,vendor/lenovo/p70/proprietary/etc,system/etc)

PRODUCT_COPY_FILES += $(call find-copy-files,*,vendor/lenovo/p70/proprietary/lib,system/lib)

PRODUCT_COPY_FILES += $(call find-copy-files,*,vendor/lenovo/p70/proprietary/lib64,system/lib64)

PRODUCT_COPY_FILES += $(call find-copy-files,*,vendor/lenovo/p70/proprietary/usr,system/usr)

PRODUCT_COPY_FILES += $(call find-copy-files,*,vendor/lenovo/p70/proprietary/xbin,system/xbin)

PRODUCT_COPY_FILES += $(call find-copy-files,*,vendor/lenovo/p70/proprietary/vendor,system/vendor)
