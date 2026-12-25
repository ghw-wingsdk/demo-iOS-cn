//
//  WAPassPlatformInfo.h
//  WASdkIntf
//
//  Created by lpw on 2025/12/30.
//  Copyright © 2025 GHW-T-01. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface WAPassPlatformInfo : NSObject


@property (nonatomic, assign) NSInteger passStatus;//月卡状态； 0-未激活 1-已激活
@property (nonatomic, assign) NSInteger subscribeStatus;//订阅状态； 0-非连续订阅 1-连续订阅
@property (nonatomic, assign) long passExpireTimestamp;//月卡过期时间戳，毫秒
@property (nonatomic, assign) NSInteger passExpireDays;//剩余过期天数，如29

@end

NS_ASSUME_NONNULL_END
