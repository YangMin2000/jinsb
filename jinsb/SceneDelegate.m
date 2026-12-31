//  SceneDelegate.m

#import "SceneDelegate.h"
#import "ViewController.h"
#import "Prefs.h"
#import "Sources.h"
#import "AppInject.h"

@interface AppStoreStyleTabBarController : UITabBarController
@end

@implementation AppStoreStyleTabBarController

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    
    // Tạo viên thuốc sáng mờ bao quanh tab đang chọn giống App Store
    NSUInteger count = self.viewControllers.count;
    if (count > 0 && self.tabBar.bounds.size.width > 0) {
        CGFloat tabW = self.tabBar.bounds.size.width / (CGFloat)count;
        CGFloat tabH = 54.0;
        CGSize pillSize = CGSizeMake(tabW - 10.0, tabH);
        
        UIGraphicsBeginImageContextWithOptions(pillSize, NO, 0.0);
        UIBezierPath *path = [UIBezierPath bezierPathWithRoundedRect:CGRectMake(0, 0, pillSize.width, pillSize.height) cornerRadius:pillSize.height / 2.0];
        [[UIColor colorWithWhite:1.0 alpha:0.16] setFill];
        [path fill];
        [[UIColor colorWithWhite:1.0 alpha:0.28] setStroke];
        path.lineWidth = 0.6;
        [path stroke];
        UIImage *indicator = UIGraphicsGetImageFromCurrentImageContext();
        UIGraphicsEndImageContext();
        
        self.tabBar.selectionIndicatorImage = indicator;
    }
}

@end

@interface SceneDelegate ()

@end

@implementation SceneDelegate


- (void)scene:(UIScene *)scene willConnectToSession:(UISceneSession *)session options:(UISceneConnectionOptions *)connectionOptions {
    prefs_keep_copy();
    UINavigationController *log = [[UINavigationController alloc] initWithRootViewController:[MainViewController shared]];
    log.tabBarItem = [[UITabBarItem alloc] initWithTitle:T(@"Memories 🇨🇳") image:[UIImage systemImageNamed:@"text.alignleft"] tag:0];
    UINavigationController *tweaks = [[UINavigationController alloc] initWithRootViewController:[TweaksViewController new]];
    tweaks.tabBarItem = [[UITabBarItem alloc] initWithTitle:T(@"Tweaks") image:[UIImage systemImageNamed:@"slider.horizontal.3"] tag:1];
    UINavigationController *sources = [[UINavigationController alloc] initWithRootViewController:[SourcesViewController new]];
    sources.tabBarItem = [[UITabBarItem alloc] initWithTitle:T(@"Sources") image:[UIImage systemImageNamed:@"shippingbox"] tag:2];
    UINavigationController *apps = [[UINavigationController alloc] initWithRootViewController:[AppsViewController new]];
    apps.tabBarItem = [[UITabBarItem alloc] initWithTitle:T(@"Apps") image:[UIImage systemImageNamed:@"app.badge.checkmark"] tag:3];
    
    AppStoreStyleTabBarController *tabs = [AppStoreStyleTabBarController new];
    tabs.viewControllers = @[log, tweaks, apps, sources];
    
    // Cấu hình lớp kính siêu mỏng xuyên thấu giống App Store iOS 27
    UITabBarAppearance *appearance = [[UITabBarAppearance alloc] init];
    [appearance configureWithTransparentBackground];
    appearance.backgroundEffect = [UIBlurEffect effectWithStyle:UIBlurEffectStyleSystemUltraThinMaterialDark];
    appearance.backgroundColor = [UIColor colorWithWhite:0.12 alpha:0.35];
    
    UIColor *activeBlue = [UIColor colorWithRed:0.04 green:0.52 blue:1.0 alpha:1.0];
    appearance.stackedLayoutAppearance.selected.iconColor = activeBlue;
    appearance.stackedLayoutAppearance.selected.titleTextAttributes = @{
        NSForegroundColorAttributeName: activeBlue,
        NSFontAttributeName: [UIFont systemFontOfSize:10.5 weight:UIFontWeightSemibold]
    };
    appearance.stackedLayoutAppearance.normal.iconColor = [UIColor colorWithWhite:0.92 alpha:0.85];
    appearance.stackedLayoutAppearance.normal.titleTextAttributes = @{
        NSForegroundColorAttributeName: [UIColor colorWithWhite:0.92 alpha:0.85],
        NSFontAttributeName: [UIFont systemFontOfSize:10.5 weight:UIFontWeightMedium]
    };
    
    tabs.tabBar.standardAppearance = appearance;
    if (@available(iOS 15.0, *)) {
        tabs.tabBar.scrollEdgeAppearance = appearance;
    }
    tabs.tabBar.tintColor = activeBlue;
    
    if ([NSProcessInfo.processInfo.arguments containsObject:@"tab=apps"]) tabs.selectedIndex = 2;
    if ([NSProcessInfo.processInfo.arguments containsObject:@"tab=tweaks"]) tabs.selectedIndex = 1;
    if ([NSProcessInfo.processInfo.arguments containsObject:@"tab=sources"]) tabs.selectedIndex = 3;
    self.window.rootViewController = tabs;
    [log.viewControllers.firstObject loadViewIfNeeded];
}


- (void)sceneDidDisconnect:(UIScene *)scene {
}


- (void)sceneDidBecomeActive:(UIScene *)scene {
}


- (void)sceneWillResignActive:(UIScene *)scene {
}


- (void)sceneWillEnterForeground:(UIScene *)scene {
}


- (void)sceneDidEnterBackground:(UIScene *)scene {
}


@end
