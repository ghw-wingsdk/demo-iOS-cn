//
//  WAUserCreateEventV2.h
//  WASdkImpl
//
//  Created by lpw on 2026/10/16.
//  Copyright © 2026 GHW-T-01. All rights reserved.
//
/**
 * ghw_user_create 用户创角事件 V2
 */
#import <WASdkIntf/WAEvent.h>

NS_ASSUME_NONNULL_BEGIN

@interface WAUserCreateEventV2 : WAEvent


/**
 * ghw_user_create 用户创角事件
 * <br>触发时机：玩家创建角色成功后调用
 *
 * @param serverId     服务器ID
 * @param gameUserId   游戏角色ID
 * @param nickname     游戏角色名（昵称）
 * @discussion registerTime 创角时间戳由 SDK 内部取当前毫秒时间戳，无需外部传递
 */
- (instancetype)initWithServerId:(nonnull NSString *)serverId
                      gameUserId:(nonnull NSString *)gameUserId
                        nickname:(nonnull NSString *)nickname
               optionalParameter:(nullable NSDictionary*)parameterDic;





@end



NS_ASSUME_NONNULL_END
