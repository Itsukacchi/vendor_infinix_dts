PRODUCT_PACKAGES += \
    DtsAudio \
    libdtsaudio \
    libdts-eagle-shared \
    libdtsdsec

PRODUCT_COPY_FILES += \
    $(call find-copy-subdir-files,*,$(LOCAL_PATH)/proprietary/vendor/etc/dts,$(TARGET_COPY_OUT_VENDOR)/etc/dts) \
    $(LOCAL_PATH)/proprietary/vendor/etc/init/dts.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/dts.rc

PRODUCT_SYSTEM_PROPERTIES += \
    ro.tran_dts.support=1

PRODUCT_VENDOR_PROPERTIES += \
    ro.vendor.tran_dts.support=1 \
    ro.vendor.dts.licensepath=/vendor/etc/dts/ \
    ro.vendor.dts.cfgpath=/vendor/etc/dts/
