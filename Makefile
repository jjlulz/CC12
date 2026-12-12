DEBUG = 0
FINALPACKAGE = 1
ARCHS = arm64 arm64e
TARGET := iphone:clang:latest:12.0
INSTALL_TARGET_PROCESSES = SpringBoard

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = CC26
CC26_FILES = Tweak.xm ControlCenter.x LegacyControlCenter.x LGGlassKit.x LGLiveBackdropView.m LGSharedSupport.m LGSupport.m LGGlass.m CC26Preferences/CC26LocalizableManager.m
CC26_CFLAGS = -fobjc-arc -Wno-error -fno-modules -Wno-deprecated-declarations
CC26_FRAMEWORKS = UIKit QuartzCore CoreMotion

include $(THEOS_MAKE_PATH)/tweak.mk

SUBPROJECTS += CC26Preferences
include $(THEOS_MAKE_PATH)/aggregate.mk
