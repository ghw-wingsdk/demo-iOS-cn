//
//  WAEventData.m
//  GHWSDKUI
//
//  Created by wuyx on 16/2/22.
//  Copyright © 2016年 GHW-T-01. All rights reserved.
//

#import "WADemoEventData.h"
#import "WADemoEventParam.h"

static NSMutableArray* _waEventDataArray;
@implementation WADemoEventData

-(NSMutableArray *)params{
    if (!_params) {
        _params = [NSMutableArray array];
    }
    return _params;
}


+ (NSString*)getOts{
    NSTimeInterval time = [[NSDate date] timeIntervalSince1970];
    long long int date = (long long int)time;
    
    NSString *ots = [NSString stringWithFormat:@"%lld", date];
    return ots;
}

+(NSMutableArray*)genarateData{
 
    if (_waEventDataArray) {
        return _waEventDataArray;
    }
    
    NSMutableArray* _waEventDataArray = [NSMutableArray array];
    
    //*** event WAEventLogin start ***
    WADemoEventData* data1 = [[WADemoEventData alloc]init];
    data1.eventName = WAEventLogin;
    [_waEventDataArray addObject:data1];
    //*** event 2）	WAEventLogin end ***
    
    
    //*** event WAEventInitiatedPayment start ***
    WADemoEventData* data2 = [[WADemoEventData alloc]init];
    data2.eventName = WAEventInitiatedPayment;
    [_waEventDataArray addObject:data2];
    //*** event WAEventInitiatedPayment end ***
    
    //*** event WAEventPayment start ***
    WADemoEventData* data3 = [[WADemoEventData alloc]init];
    data3.eventName = WAEventPayment;
    
    WADemoEventParam* param3_1 = [[WADemoEventParam alloc]init];
    param3_1.paramName = WAEventParameterNameTransactionId;
    param3_1.paramDesc = @"string";
    param3_1.paramType = GHWParamTypeString;
    [data3.params addObject:param3_1];
    WADemoEventParam* param3_2 = [[WADemoEventParam alloc]init];
    param3_2.paramName = WAEventParameterNameCurrencyType;
    param3_2.paramDesc = @"string";
    param3_2.paramType = GHWParamTypeString;
    param3_2.paramDefValue = @"USD";
    [data3.params addObject:param3_2];
    WADemoEventParam* param3_3 = [[WADemoEventParam alloc]init];
    param3_3.paramName = WAEventParameterNameCurrencyAmount;
    param3_3.paramDesc = @"double";
    param3_3.paramType = GHWParamTypeDouble;
    [data3.params addObject:param3_3];
    WADemoEventParam* param3_4 = [[WADemoEventParam alloc]init];
    param3_4.paramName = WAEventParameterNameVirtualCoinAmount;
    param3_4.paramDesc = @"int";
    param3_4.paramType = GHWParamTypeInt;
    [data3.params addObject:param3_4];
    WADemoEventParam* param3_5 = [[WADemoEventParam alloc]init];
    param3_5.paramName = WAEventParameterNameIAPId;
    param3_5.paramDesc = @"string";
    param3_5.paramType = GHWParamTypeString;
    [data3.params addObject:param3_5];
    WADemoEventParam* param3_6 = [[WADemoEventParam alloc]init];
    param3_6.paramName = WAEventParameterNameIAPName;
    param3_6.paramDesc = @"string";
    param3_6.paramType = GHWParamTypeString;
    [data3.params addObject:param3_6];
    [_waEventDataArray addObject:data3];
    //*** event WAEventPayment end ***
    
    
    //*** event WAEventInitiatedPurchase start ***
    WADemoEventData* data4 = [[WADemoEventData alloc]init];
    data4.eventName = WAEventInitiatedPurchase;
    [_waEventDataArray addObject:data4];
    //*** event WAEventInitiatedPurchase end ***
    
    //*** event WAEventPurchase start ***
    WADemoEventData* data5 = [[WADemoEventData alloc]init];
    data5.eventName = WAEventPurchase;
    
    WADemoEventParam* param5_1 = [[WADemoEventParam alloc]init];
    param5_1.paramName = WAEventParameterNameItemName;
    param5_1.paramDesc = @"string";
    param5_1.paramType = GHWParamTypeString;
    [data5.params addObject:param5_1];
    WADemoEventParam* param5_2 = [[WADemoEventParam alloc]init];
    param5_2.paramName = WAEventParameterNameItemAmount;
    param5_2.paramDesc = @"int";
    param5_2.paramType = GHWParamTypeInt;
    [data5.params addObject:param5_2];
    WADemoEventParam* param5_3 = [[WADemoEventParam alloc]init];
    param5_3.paramName = WAEventParameterNamePrice;
    param5_3.paramDesc = @"double";
    param5_3.paramType = GHWParamTypeDouble;
    [data5.params addObject:param5_3];
    
    [_waEventDataArray addObject:data5];
    //*** event WAEventPurchase end ***
    
    
    
    //*** event WAEventGoldUpdate start ***
    WADemoEventData* data9 = [[WADemoEventData alloc]init];
    data9.eventName = WAEventGoldUpdate;

    WADemoEventParam* param9_1 = [[WADemoEventParam alloc]init];
    param9_1.paramName = WAEventParameterNameGoldType;
    param9_1.paramDesc = @"int";
    param9_1.paramType = GHWParamTypeInt;
    param9_1.paramDefValue = @"1";
    [data9.params addObject:param9_1];
    WADemoEventParam* param9_2 = [[WADemoEventParam alloc]init];
    param9_2.paramName = WAEventParameterNameApproach;
    param9_2.paramDesc = @"string";
    param9_2.paramType = GHWParamTypeString;
    [data9.params addObject:param9_2];
    WADemoEventParam* param9_3 = [[WADemoEventParam alloc]init];
    param9_3.paramName = WAEventParameterNameAmount;
    param9_3.paramDesc = @"int";
    param9_3.paramType = GHWParamTypeInt;
    [data9.params addObject:param9_3];
    WADemoEventParam* param9_4 = [[WADemoEventParam alloc]init];
    param9_4.paramName = WAEventParameterNameCurrentAmount;
    param9_4.paramDesc = @"int";
    param9_4.paramType = GHWParamTypeInt;
    [data9.params addObject:param9_4];
    [_waEventDataArray addObject:data9];
    //*** event WAEventGoldUpdate end ***
    
    //*** event WAEventTaskUpdate start ***
    WADemoEventData* data10 = [[WADemoEventData alloc]init];
    data10.eventName = WAEventTaskUpdate;

    WADemoEventParam* param10_1 = [[WADemoEventParam alloc]init];
    param10_1.paramName = WAEventParameterNameTaskId;
    param10_1.paramDesc = @"string";
    param10_1.paramType = GHWParamTypeString;
    [data10.params addObject:param10_1];
    WADemoEventParam* param10_2 = [[WADemoEventParam alloc]init];
    param10_2.paramName = WAEventParameterNameTaskName;
    param10_2.paramDesc = @"string";
    param10_2.paramType = GHWParamTypeString;
    [data10.params addObject:param10_2];
    WADemoEventParam* param10_3 = [[WADemoEventParam alloc]init];
    param10_3.paramName = WAEventParameterNameTaskType;
    param10_3.paramDesc = @"string";
    param10_3.paramType = GHWParamTypeString;
    [data10.params addObject:param10_3];
    WADemoEventParam* param10_4 = [[WADemoEventParam alloc]init];
    param10_4.paramName = WAEventParameterNameTaskStatus;
    param10_4.paramDesc = @"int(1,2,3,4)";
    param10_4.paramType = GHWParamTypeInt;
    param10_4.paramDefValue = @"1";
    [data10.params addObject:param10_4];
    
    [_waEventDataArray addObject:data10];
    //*** event WAEventTaskUpdate end ***
    
    
    return _waEventDataArray;
}


+(WADemoEventData*)dealWithData:(WADemoEventData*)data{
    data.value = @"0";
    [data.params enumerateObjectsUsingBlock:^(id  _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        WADemoEventParam* eventParamObj = obj;
        if (!eventParamObj.paramDefValue) {
            if (eventParamObj.paramType == GHWParamTypeString) {
                eventParamObj.paramDefValue = eventParamObj.paramName;
            }else{
                eventParamObj.paramDefValue = @"0";
            }
        }
    }];
    return data;
}

+(WADemoEventData*)getEventDataWithEventName:(NSString*)eventName{
    
    NSMutableArray* eventDataArray = [self genarateData];
    
    __block WADemoEventData* eventData;
    __block BOOL isCustom = YES;
    [eventDataArray enumerateObjectsUsingBlock:^(id  _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        WADemoEventData* eventDataObj = obj;
        if ([eventDataObj.eventName isEqualToString:eventName]) {
            isCustom = NO;
            eventData = eventDataObj;
            [self dealWithData:eventData];
            *stop = YES;
        }
    }];
    
    if (isCustom) {
        eventData = [[WADemoEventData alloc]init];
        eventData.eventName = eventName;
        eventData.on = YES;
        eventData.eventNameOn = YES;
        eventData.paramDictOn = YES;
    }
    
    return eventData;
}
@end
