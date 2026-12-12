
ARCHS = arm64
TARGET := iphone:clang:latest:12.0

include $(THEOS)/makefiles/common.mk

BUNDLE_NAME = CC26Preferences

CC26Preferences_FILES = CC26RootListController.m CC26LocalizableManager.m
CC26Preferences_FRAMEWORKS = UIKit Foundation
CC26Preferences_PRIVATE_FRAMEWORKS =
CC26Preferences_INSTALL_PATH = /Library/PreferenceBundles
CC26Preferences_CFLAGS = -fobjc-arc -Wdeprecated-declarations -Wno-deprecated-declarations -fno-modules
CC26Preferences_LDFLAGS = -Wl,-undefined,dynamic_lookup

include $(THEOS_MAKE_PATH)/bundle.mk
