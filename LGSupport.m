
#import "LGSupport.h"
#import <objc/runtime.h>

static NSString * const kLGLocalPrefs = @"dylv.liquidassprefs";

static NSDictionary *LGLocalPrefs(void) {
    static NSDictionary *prefs;
    static dispatch_once_t once;

    dispatch_once(&once, ^{
        prefs = [NSDictionary dictionaryWithContentsOfFile:
            @"/var/mobile/Library/Preferences/dylv.liquidassprefs.plist"] ?: @{};
    });

    return prefs;
}

BOOL LGPrefBool(NSString *key, BOOL fallback) {
    id value = LGLocalPrefs()[key];
    return value ? [value boolValue] : fallback;
}

CGFloat LGPrefFloat(NSString *key, CGFloat fallback) {
    id value = LGLocalPrefs()[key];
    return value ? [value doubleValue] : fallback;
}

BOOL LGActive(void) {
    return LGPrefBool(@"Enabled", YES);
}

BOOL LGHostEnabled(NSString *prefix) {
    NSString *key = [prefix stringByAppendingString:@".Enabled"];
    return LGPrefBool(key, YES);
}

/* Optional Metal bridge is disabled because LGKCore.dylib was not supplied. */
BOOL LGMetalAllowed(void) {
    return NO;
}

void LGMetalMarkerSet(void) {}

void LGMetalMarkerClear(void) {}
