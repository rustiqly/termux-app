LOCAL_PATH:= $(call my-dir)
include $(CLEAR_VARS)
LOCAL_MODULE:= libtermux
LOCAL_SRC_FILES:= termux.c
# 16 KB page compatibility (Android 15+ devices). This has to be a LINK flag: the
# same -Wl, string in externalNativeBuild cFlags only reaches the compiler and
# left every LOAD segment aligned to 0x1000.
LOCAL_LDFLAGS:= -Wl,-z,max-page-size=16384
include $(BUILD_SHARED_LIBRARY)
