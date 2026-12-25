//
//  WAPlatformAccountInfo.h
//  WASdkIntf
//
//  Created by lpw on 2022/6/14.
//  Copyright © 2022 GHW-T-01. All rights reserved.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface WAPlatformAccountInfo : NSObject
@property(copy,nonatomic)NSString *nickname;
@property(copy,nonatomic)NSString *picture;
@property(copy,nonatomic)NSString *platform;

@end

NS_ASSUME_NONNULL_END
