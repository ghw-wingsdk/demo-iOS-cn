//
//  WASDKCore.h
//  WASDKUI
//
//  Created by wuyx on 15/9/24.
//  Copyright (c) 2015年 GHW-T-01. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <WASdkIntf/WASdkIntf.h>
#import <WACommon/WACommon.h>
NS_ASSUME_NONNULL_BEGIN
#define WASdkLog(fmt,...) {\
if([WACoreProxy displayLog]){\
NSLog((@"WASDK LOG [(version %@) %s ]:" fmt), [WASdkCore getVersion],__FUNCTION__, ##__VA_ARGS__);\
[WACoreProxy addLogWithString:[NSString stringWithFormat:(@"(version %@) %s ]:" fmt),[WASdkCore getVersion],__FUNCTION__, ##__VA_ARGS__]];\
}\
}

@interface WASdkCore : WACore

/**
 *  初始化
 */
+(void)init;


/**
 *  初始化(20221027 新增回掉)
 */
+(void)initWithCompletionHandler:(void (^_Nullable)(void))completionHandler;

/**
 *  设置调试模式
 *
 *  @param sdkType 0 国外，1 国内
 */
+(void)setSDKType:(NSInteger)sdkType;
/**
 *  获取sdk类型 0 国外，1 国内
 */
+(NSInteger)getSDKType;
/**
 *  设置调试模式
 *
 *   isDebugMode
 */
+(void)setDebugMode:(BOOL)isDebugMode;

/**
 *  是否调试模式
 */
+(BOOL)isDebugMode;

/**
 *  获取gameUserId
 */
+(NSString*)getGameUserId;

/**
 *  获取serverId
 */
+(NSString*)getServerId;

/**
 *  设置userId
 */
+(NSString*)getUserId;

/**
 *  获取level
 */
+(int)getLevel;


/**
 *  appId
 */
+(NSString*)getAppId;

/**
 *  appKey
 */
+(NSString*)getAppKey;

/**
 *  clientId
 */
+(NSString*)getClientId;

/**
 *  设置clientId
 *
 *   clientId
 */
+(void)setClientId:(NSString*)clientId;

/**
 *  添加日志
 */
+(void)addLogWithString:(NSString*)string;

+(void)addEventContentWithString:(NSString*)string;

+(void)setParamConfig:(void(^)(NSError* error,WAParamConfigObj* config))block;

+(WAParamConfigObj*)getParamConfig;
/**
 *  版本信息
 */
+(NSString*)getVersion;

/**
 
 sdk内部使用，tta结果后，调用是否需要弹出（didomisdk 初始化快，tta结果慢点情况）
 */
+ (BOOL)needShowCmpUI;
+ (void)showDidomiUI;

+ (void)showConsentPreferences;

//方法来控制同意设置按钮的显示和隐藏。如果不在生效地区（一般指欧盟），回调结果会返回false，此时应该隐藏按钮，否则返回true则需要显示
+ (void)checkConsentPreferencesWithCompletion:(void (^)(NSError *error, BOOL isShow))completionBlock;

@end
NS_ASSUME_NONNULL_END
