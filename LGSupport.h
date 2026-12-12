#pragma once
#import <UIKit/UIKit.h>
BOOL LGPrefBool(NSString *key, BOOL fallback);
CGFloat LGPrefFloat(NSString *key, CGFloat fallback);
BOOL LGActive(void);
BOOL LGHostEnabled(NSString *prefix);
BOOL LGMetalAllowed(void);
void LGMetalMarkerSet(void);
void LGMetalMarkerClear(void);
void LGLog(NSString *format, ...);
