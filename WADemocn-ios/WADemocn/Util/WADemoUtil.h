//
//  GHWUtil.h
//  GHWSDKDemo
//
//  Created by wuyx on 16/2/24.
//  Copyright © 2016年 GHW. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
@interface WADemoUtil : NSObject
+(UIViewController *)getCurrentVC;
// Scene 生命周期下 UIApplication 的 keyWindow/statusBarFrame/statusBarOrientation 均已废弃，
// 统一从当前前台 UIWindowScene 获取。
+(UIWindow *)currentWindow;
+(CGRect)statusBarFrame;
// Scene 下 statusBarOrientation 已弃用，从当前前台 UIWindowScene 获取界面方向
+(UIInterfaceOrientation)currentInterfaceOrientation;
+(void)addOrientationNotification:(id)observer selector:(SEL)selector object:(id)object;
+(void)removeOrientationNotification:(id)observer object:(id)object;
// UIAlertView 已弃用，统一用 UIAlertController 封装；completion 为点击 OK 后回调（可为 nil）
+(void)showAlertWithTitle:(NSString *)title message:(NSString *)message;
+(void)showAlertWithTitle:(NSString *)title message:(NSString *)message completion:(void (^)(void))completion;
+(id)toArrayOrNSDictionary:(NSString *)jsonString;
+(NSString*)toJSONStringFromDictionary:(NSDictionary*)dict;
@end
