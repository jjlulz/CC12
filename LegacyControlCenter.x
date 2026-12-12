#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>
#import "LGGlass.h"
#import <objc/runtime.h>

/*
 * iOS 12 Control Center predates CCUIContentModuleContainerView and the
 * iOS 13 modular overlay classes. This deliberately styles the legacy
 * controller's view tree instead of calling newer UIKit/CC private APIs.
 */
static void CC12StyleTree(UIView *root, NSUInteger depth) {
    if (!root || depth > 12) return;
    NSString *name = NSStringFromClass(root.class);
    BOOL moduleLike = ([name rangeOfString:@"Module" options:NSCaseInsensitiveSearch].location != NSNotFound) ||
                      ([name rangeOfString:@"Section" options:NSCaseInsensitiveSearch].location != NSNotFound);
    BOOL sliderLike = ([name rangeOfString:@"Slider" options:NSCaseInsensitiveSearch].location != NSNotFound);
    BOOL backgroundLike = ([name rangeOfString:@"Background" options:NSCaseInsensitiveSearch].location != NSNotFound) ||
                          ([name rangeOfString:@"Material" options:NSCaseInsensitiveSearch].location != NSNotFound);
    if (backgroundLike && root.bounds.size.width > 40 && root.bounds.size.height > 40) {
        CGFloat glassRadius = MIN(32.0, MIN(root.bounds.size.width, root.bounds.size.height) * 0.12);
        LGInstallGlass(root, @"ControlCenter", glassRadius);
    }
    if ((moduleLike || sliderLike) && root.bounds.size.width > 20 && root.bounds.size.height > 20) {
        CGFloat radius = sliderLike ? MIN(root.bounds.size.width, root.bounds.size.height) / 2.0 :
                         MIN(28.0, MIN(root.bounds.size.width, root.bounds.size.height) * 0.22);
        root.layer.cornerRadius = radius;
        root.layer.masksToBounds = YES;
        root.layer.borderWidth = 1.0;
        root.layer.borderColor = [UIColor colorWithWhite:1.0 alpha:0.12].CGColor;
    }
    for (UIView *child in root.subviews) CC12StyleTree(child, depth + 1);
}

%hook CCUIControlCenterViewController
- (void)viewDidLayoutSubviews {
    %orig;
    if (LGActive() && LGHostEnabled(@"ControlCenter")) CC12StyleTree(self.view, 0);
}
%end
