//
//  GHWUtil.m
//  GHWSDKDemo
//
//  Created by wuyx on 16/2/24.
//  Copyright © 2016年 GHW. All rights reserved.
//

#import "WADemoUtil.h"

// Scene 生命周期下 UIApplication 的 keyWindow/statusBarFrame/statusBarOrientation 均已废弃，
// 统一从当前前台 UIWindowScene 获取。
static UIWindowScene *WADemoForegroundWindowScene(void) {
    UIWindowScene *fallback = nil;
    for (UIScene *scene in [UIApplication sharedApplication].connectedScenes) {
        if (![scene isKindOfClass:[UIWindowScene class]]) {
            continue;
        }
        UIWindowScene *windowScene = (UIWindowScene *)scene;
        if (windowScene.activationState == UISceneActivationStateForegroundActive) {
            return windowScene;
        }
        if (!fallback) {
            fallback = windowScene;
        }
    }
    return fallback;
}

@implementation WADemoUtil

+(UIWindow *)currentWindow{
    UIWindowScene *windowScene = WADemoForegroundWindowScene();
    UIWindow *normalWindow = nil;
    for (UIWindow *window in windowScene.windows) {
        if (window.isKeyWindow) {
            return window;
        }
        if (!normalWindow && window.windowLevel == UIWindowLevelNormal) {
            normalWindow = window;
        }
    }
    return normalWindow;
}

+(CGRect)statusBarFrame{
    CGRect statusBarFrame = WADemoForegroundWindowScene().statusBarManager.statusBarFrame;
    if (statusBarFrame.size.width <= 0 || statusBarFrame.size.height <= 0) {
        // 兜底：windowScene 尚未激活时 statusBarFrame 仍为 CGRectZero，用窗口安全区高度代替，
        // 否则自定义导航栏会顶到 y=0，返回按钮被状态栏/灵动岛盖住而点不到。
        UIWindow *window = [self currentWindow];
        CGFloat top = window.safeAreaInsets.top;
        if (top > 0) {
            statusBarFrame = CGRectMake(0, 0, window.bounds.size.width, top);
        }
    }
    return statusBarFrame;
}
+(UIInterfaceOrientation)currentInterfaceOrientation{
    UIWindowScene *windowScene = WADemoForegroundWindowScene();
    if (!windowScene) {
        return UIInterfaceOrientationPortrait;
    }
    return windowScene.interfaceOrientation;
}

+(UIViewController *)getCurrentVC
{
    UIViewController *result = nil;
    
    UIWindow* window = [self currentWindow];
    if (!window) {
        return nil;
    }

    UIView *frontView = [[window subviews] objectAtIndex:0];
    id nextResponder = [frontView nextResponder];
    
    if ([nextResponder isKindOfClass:[UIViewController class]])
        result = nextResponder;
    else
        result = window.rootViewController;
    
    return result;
}

+(void)showAlertWithTitle:(NSString *)title message:(NSString *)message{
    [self showAlertWithTitle:title message:message completion:nil];
}

+(void)showAlertWithTitle:(NSString *)title message:(NSString *)message completion:(void (^)(void))completion{
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:title message:message preferredStyle:UIAlertControllerStyleAlert];
    [alert addAction:[UIAlertAction actionWithTitle:@"OK" style:UIAlertActionStyleDefault handler:^(UIAlertAction *action) {
        if (completion) {
            completion();
        }
    }]];
    [[self getCurrentVC] presentViewController:alert animated:YES completion:nil];
}

+(void)addOrientationNotification:(id)observer selector:(SEL)selector object:(id)object{
    NSString* model = [UIDevice currentDevice].model;
    if (![@"iPhone" isEqualToString:model]) {
        [[UIDevice currentDevice] beginGeneratingDeviceOrientationNotifications];
        [[NSNotificationCenter defaultCenter] addObserver:observer
                                                 selector:selector
                                                     name:UIDeviceOrientationDidChangeNotification
                                                   object:object
         ];
    }
    
}
+(void)removeOrientationNotification:(id)observer object:(id)object{
    NSString* model = [UIDevice currentDevice].model;
    if (![@"iPhone" isEqualToString:model]){
        [[NSNotificationCenter defaultCenter] removeObserver:observer
                                                        name:UIDeviceOrientationDidChangeNotification
                                                      object:object
         ];
        [[UIDevice currentDevice]endGeneratingDeviceOrientationNotifications];
    }
}

// 将JSON串转化为字典或者数组
+ (id)toArrayOrNSDictionary:(NSString *)jsonString{
    if (!jsonString) {
        return nil;
    }
    NSData* jsonData = [jsonString dataUsingEncoding:NSUTF8StringEncoding];
    NSError *error = nil;
    id jsonObject = [NSJSONSerialization JSONObjectWithData:jsonData
                                                    options:NSJSONReadingMutableLeaves
                                                      error:&error];
    if (jsonObject != nil && error == nil){
        return jsonObject;
    }else{
        // 解析错误
        return nil;
    }
    
}

+(NSString*)toJSONStringFromDictionary:(NSDictionary*)dict{
    NSError *parseError = nil;
    NSData  *jsonData = [NSJSONSerialization dataWithJSONObject:dict options:0 error:&parseError];
    NSString* jsonStr = [[NSString alloc] initWithData:jsonData encoding:NSUTF8StringEncoding];
    return [jsonStr stringByReplacingOccurrencesOfString:@"\\/" withString:@"/"];
}
@end
