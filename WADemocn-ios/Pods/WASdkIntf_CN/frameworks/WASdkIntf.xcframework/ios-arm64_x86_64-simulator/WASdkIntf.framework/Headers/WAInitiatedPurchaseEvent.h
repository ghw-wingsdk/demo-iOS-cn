//
//  WAInitiatedPurchaseEvent.h
//  WASdkImpl
//
//  Created by lpw on 2025/2/27.
//  Copyright © 2025 GHW-T-01. All rights reserved.
//
/**
 * ghw_initiated_purchase 点击购买事件（虚拟货币）
 */
#import <WASdkIntf/WAEvent.h>

NS_ASSUME_NONNULL_BEGIN

@interface WAInitiatedPurchaseEvent : WAEvent
- (instancetype)init;
@end

NS_ASSUME_NONNULL_END
