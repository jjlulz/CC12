#pragma once
#import <UIKit/UIKit.h>
BOOL LGGlassSupported(void);
BOOL LGMetalPrepare(void);
void LGRemoveGlass(UIView *stock);
UIView *LGInstallGlass(UIView *stock, NSString *prefix, CGFloat radius);
void LGDumpOnce(UIView *view, NSString *tag);
