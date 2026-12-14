// Minimal Objective-C declarations for the public UIKit, Foundation and WebKit APIs used below.
typedef struct { struct {double x,y;} origin; struct {double width,height;} size; } Rect;
typedef signed char BOOL;
@class NSString, NSURL;
__attribute__((objc_root_class)) @interface NSObject
+ (instancetype)alloc;
- (instancetype)init;
@end
@interface NSString:NSObject
- (NSString *)stringByAppendingPathComponent:(NSString *)part;
@end
@interface NSURL:NSObject
+ (NSURL *)fileURLWithPath:(NSString *)path isDirectory:(BOOL)directory;
- (NSURL *)URLByAppendingPathComponent:(NSString *)name;
@end
@interface NSBundle:NSObject
+ (NSBundle *)mainBundle;
- (NSString *)bundlePath;
@end
@interface UIScreen:NSObject
+ (UIScreen *)mainScreen;
- (Rect)bounds;
@end
@interface UIView:NSObject
- (instancetype)initWithFrame:(Rect)bounds;
- (void)setAutoresizingMask:(unsigned long)mask;
@end
@interface UIViewController:NSObject
- (void)setView:(UIView *)view;
@end
@interface UIWindow:UIView
- (void)setRootViewController:(UIViewController *)controller;
- (void)makeKeyAndVisible;
@end
@interface WKWebViewConfiguration:NSObject
- (void)setAllowsInlineMediaPlayback:(BOOL)value;
@end
@interface UIScrollView:UIView
- (void)setContentInsetAdjustmentBehavior:(long)value;
- (void)setScrollEnabled:(BOOL)value;
@end
@interface WKWebView:UIView
- (instancetype)initWithFrame:(Rect)frame configuration:(WKWebViewConfiguration *)config;
- (UIScrollView *)scrollView;
- (id)loadFileURL:(NSURL *)file allowingReadAccessToURL:(NSURL *)url;
@end
extern int UIApplicationMain(int,char **,NSString *,NSString *);
@interface GameController:UIViewController
@end
@implementation GameController
- (BOOL)prefersStatusBarHidden {return 1;}
- (unsigned long)supportedInterfaceOrientations {return 24;}
@end
@interface GameDelegate:NSObject { UIWindow *_window; }
@property(nonatomic,retain) UIWindow *window;
@end
@implementation GameDelegate
@synthesize window=_window;
- (BOOL)application:(id)application didFinishLaunchingWithOptions:(id)options {
 Rect frame=[[UIScreen mainScreen] bounds];
 _window=[[UIWindow alloc] initWithFrame:frame];
 GameController *controller=[[GameController alloc] init];
 WKWebViewConfiguration *config=[[WKWebViewConfiguration alloc] init];
 [config setAllowsInlineMediaPlayback:1];
 WKWebView *game=[[WKWebView alloc] initWithFrame:frame configuration:config];
 [game setAutoresizingMask:18];
 [[game scrollView] setContentInsetAdjustmentBehavior:2];
 [[game scrollView] setScrollEnabled:0];
 [controller setView:game];
 [_window setRootViewController:controller];
 [_window makeKeyAndVisible];
 NSString *dir=[[[NSBundle mainBundle] bundlePath] stringByAppendingPathComponent:@"web"];
 NSURL *base=[NSURL fileURLWithPath:dir isDirectory:1];
 [game loadFileURL:[base URLByAppendingPathComponent:@"index.html"] allowingReadAccessToURL:base];
 return 1;
}
@end
int main(int argc,char **argv){ @autoreleasepool { return UIApplicationMain(argc,argv,0,@"GameDelegate"); } }
