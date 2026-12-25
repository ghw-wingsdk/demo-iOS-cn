//
//  WAUserImportEvent.h
//  WASdkImpl
//
//  Created by lpw on 2025/2/27.
//  Copyright © 2025 GHW-T-01. All rights reserved.
//
/**
 * ghw_user_import 用户进服事件
 */
#import <WASdkIntf/WAEvent.h>

NS_ASSUME_NONNULL_BEGIN

@interface WAUserImportEvent : WAEvent

- (instancetype)initWithServerId:(nonnull NSString *)serverId
                      gameUserId:(nonnull NSString *)gameUserId
                        nickname:(nonnull NSString *)nickname
                           level:(int)level
                    isFirstEnter:(BOOL)isFirstEnter;
@end

NS_ASSUME_NONNULL_END
