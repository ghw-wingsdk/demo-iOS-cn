//
//  WALvXEvent.h
//  WASdkImpl
//
//  Created by lpw on 2025/2/27.
//  Copyright © 2025 GHW-T-01. All rights reserved.
//

#import <WASdkIntf/WAEvent.h>

NS_ASSUME_NONNULL_BEGIN

@interface WALvXEvent : WAEvent


/**
 * ghw_self_lv_x 关键等级，传递时，只需传递int类型的级别，sdk内部会自动携带ghw_self_lv_前缀
 * <br>触发时机：玩家达到关键等级（需要运营决定）时调用
 *
 * @param level 关键等级
 */
- (instancetype)initWithLevel:(int)level;




@end



NS_ASSUME_NONNULL_END
