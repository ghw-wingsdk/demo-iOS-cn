//
//  WATrackProxy.h
//  WASdkIntfUI
//
//  Created by WA-T-01 on 16/3/1.
//  Copyright © 2016年 WA-T-01. All rights reserved.
//

#import <Foundation/Foundation.h>

//数据类型
typedef enum WAParameterType{
    WAParameterTypeString,
    WAParameterTypeInt,
    WAParameterTypeDouble,
    WAParameterTypeBool,
    WAParameterTypeEnumThree,
    WAParameterTypeData
}WAParameterType;

//支付类型
//typedef enum WAEnumPaymentType{
//    WAEnumPaymentTypeGoogle,
//    WAEnumPaymentTypeApple,
//    WAEnumPaymentTypeFree
//}WAEnumPaymentType;

//性别
typedef enum WAEnumGender{
    WAEnumGenderFemale,
    WAEnumGenderMale,
    WAEnumGenderUnknown
}WAEnumGender;

//levelType
typedef enum WALevelType{
    // Highest level reached
    WALevelTypeHighestLevelReached  = 1,
    // Current area level reached
    WALevelTypeCurrentArea  = 2,
    // Current character level reached
    WALevelTypeCharacterLevel  = 3,
    // Other sequential level reached
    WALevelTypeOtherSequential   = 4,
    // Current non sequential level reached
    WALevelTypeOtherNonsequential = 5
    
} WALevelType;




extern NSString* WAEventParameterNameCustomMethodPrefix;//自定义事件名称前缀


extern NSString* WAEventParameterNameApplePayLogCustomPrefix;//苹果支付自定义事件名称前缀


extern NSString *const WAEventLaunch;
extern NSString *const WAEventStartUp;
extern NSString *const WAEventCompleteRegistration;
extern NSString *const WAEventLogin;
extern NSString *const WAEventInitiatedPayment;
extern NSString *const WAEventPayment;
extern NSString *const WAEventInitiatedPurchase;
extern NSString *const WAEventPurchase;
extern NSString *const WAEventLevelAchieved;
extern NSString *const WAEventAddToCart;
extern NSString *const WAEventAddToWishlist;
extern NSString *const WAEventSearch;
extern NSString *const WAEventSpentCredits;
extern NSString *const WAEventAchievementUnlocked;
extern NSString *const WAEventContentView;
extern NSString *const WAEventShare;
extern NSString *const WAEventInvite;
extern NSString *const WAEventReEngage;
extern NSString *const WAEventUpdate;
extern NSString *const WAEventOpenedFromPushNotification;
extern NSString *const WAEventUserInfoUpdate;
extern NSString *const WAEventUserCreate;
extern NSString *const WAEventTaskUpdate;
extern NSString *const WAEventGoldUpdate;
extern NSString *const WAEventUserImport;
extern NSString *const WAEventSelfTutorialCompleted; // 新手教程完成（游戏侧上报，浮窗“每日新手”自动弹出依此触发）
extern NSString *const WAEventSession;

extern NSString *const WAEventAFTrackingInit;

extern NSString *const WAEventInitiatedLoginWay; // 获取登录方式之前
extern NSString *const WAEventPostLoginWay; // 获取登录方式之后
extern NSString *const WAEventInitiatedPlatformLogin; // 进行登录之前
extern NSString *const WAEventPostThirdPartyLogin; // 进行第三方渠道登录之后
extern NSString *const WAEventPostWingLogin; // 进行WING平台登录之后


//苹果支付事件上报打点事件名20200302
extern NSString *const WAEventForHandTransaction; 	  		//手动消耗事件
extern NSString *const WAEventForApplePayStateChanged;		 //苹果支付状态改变
extern NSString *const WAEventForOrderCheckNoTransaction;    //下单检测未消耗事件

// 20250717
extern NSString *const WAEventAdmobAd_Show;    //admob 广告事件
extern NSString *const WAEventParameterNameAdmobAdType; //admob 广告事件参数 adtype
extern NSString *const WAEventParameterNameAdmobAdName; //admob 广告事件参数 adname
extern NSString *const WAEventAdmobAd_Show_Success; //admob 展示成功




// 202508 浮窗有关4. 7.0增加
extern NSString *const WAEvent_GHW_FLOATING_PAGE_USER_OPEN ;// 用户点击打开浮窗
extern NSString *const WAEvent_GHW_FLOATING_PAGE_AUTO_OPEN;// 自动打开浮窗
extern NSString *const WAEvent_GHW_FLOATING_PAGE_CLOSE ;// 关闭浮窗
extern NSString *const WAEvent_GHW_FLOATING_PAGE_OPEN_WEB_PAGE ;// 关闭浮窗



extern NSString *const WAEvent_GHW_FLOATING_PAGE_UPDATE_NOT_REMIND ;// 浮窗勾选不再提醒状态更新
extern NSString *const WAEvent_GHW_FLOATING_PAGE_CALL_SHOW_ADS;// 浮窗调用广告接口

// 代金券有关
extern NSString *const WAEvent_GHW_COINS_USE_ALERT; // coins足够
extern NSString *const WAEvent_GHW_COINS_INSUFFICIENT_ALERT;// coins不足

// 客服中心有关
extern NSString *const WAEvent_GHW_SUPPORT_CENTER_CLICK;// 客服中心 item 点击
extern NSString *const WAEventParameterNameClickItem;// 客服中心 item 点击参数 clickItem

// Consent 弹窗（Didomi）有关
extern NSString *const WAEvent_GHW_CONSENT_DIALOG_SHOW;// Consent 弹窗显示
extern NSString *const WAEvent_GHW_CONSENT_DIALOG_CLICK;// Consent 弹窗按钮点击，参数 type

//快速登录
extern NSString *const WAEvent_GHW_AUTH_LOGIN ; //充值中心授权登录

// 预购用户查询结果上报
extern NSString *const WAEvent_GHW_PREORDER; // 预购查询事件
extern NSString *const WAEventParameterNameIsPreorder; // 是否预购用户 0/1
extern NSString *const WAEventParameterNamePreorderDate; // 预购时间戳（秒）
extern NSString *const WAEventParameterNameAppTransactionId; // App交易唯一标识



extern NSString *const WAEventParameterNameCoinsInsufficientChoose ;

extern NSString *const WAEventParameterNameRegistrationMethod;

extern NSString *const WAEventParameterNameCurrencyType;
extern NSString *const WAEventParameterNamePrice;
extern NSString *const WAEventParameterNameContentType;
extern NSString *const WAEventParameterNameContentID;
extern NSString *const WAEventParameterNameQuantity;
extern NSString *const WAEventParameterNameSearchString;
extern NSString *const WAEventParameterNameSuccess ;
extern NSString *const WAEventParameterNameMaxRatingValue;
extern NSString *const WAEventParameterNamePaymentInfoAvailable;
extern NSString *const WAEventParameterNameItemAmount;
extern NSString *const WAEventParameterNameItemName;//道具名称
extern NSString *const WAEventParameterNameItemId;
extern NSString *const WAEventParameterNameLevel ;
extern NSString *const WAEventParameterNameLevelInfo;
extern NSString *const WAEventParameterNameLevelType;
extern NSString *const WAEventParameterNameScore;
extern NSString *const WAEventParameterNameDescription ;

extern NSString *const WAEventParameterNameGender;
extern NSString *const WAEventParameterNameAge;
extern NSString *const WAEventParameterNameAccountType;
extern NSString *const WAEventParameterNameDeviceId;
extern NSString *const WAEventParameterNameIDFA;
extern NSString *const WAEventParameterNameServerId;

extern NSString *const WAEventParameterNameStartTime;
extern NSString *const WAEventParameterNameNowTime;
extern NSString *const WAEventParameterNameSessionType;
extern NSString *const WAEventParameterUnAdult;

extern NSString *const WAEventParameterNameTransactionId;
extern NSString *const WAEventParameterNamePaymentType;
extern NSString *const WAEventParameterNameCurrencyAmount;
extern NSString *const WAEventParameterNameVirtualCoinAmount;
extern NSString *const WAEventParameterNameVirtualCurrency;
extern NSString *const WAEventParameterNameIAPName;
extern NSString *const WAEventParameterNamePaymentType;
extern NSString *const WAEventParameterNameIAPAmount;
extern NSString *const WAEventParameterNameIAPId;
extern NSString *const WAEventParameterNameReceipt;
extern NSString *const WAEventParameterNameProductIdentifier;
extern NSString *const WAEventParameterNameRevenue;

extern NSString *const WAEventParameterNameIsFirstEnter;

extern NSString *const WAEventParameterNameTZ;//时区
extern NSString *const WAEventParameterNameDevice;//设备
extern NSString *const WAEventParameterNameProduct;//设备产品
extern NSString *const WAEventParameterNameModel;//设备版本
extern NSString *const WAEventParameterNameDeviceType;//类型
extern NSString *const WAEventParameterNameDeviceBrand;//品牌
extern NSString *const WAEventParameterNameOP;//运营商
extern NSString *const WAEventParameterNameNetwork;//网络制式
extern NSString *const WAEventParameterNameOS;//系统
extern NSString *const WAEventParameterNameResolution;//分辨率

extern NSString *const WAEventParameterNameLoginPlatform ;
extern NSString *const WAEventParameterNamePuserId ;


extern NSString *const WAEventParameterNameOsign;

//创建角色
extern NSString *const WAEventParameterNameRegisterTime;//注册时间

//玩家任务统计
extern NSString *const WAEventParameterNameTaskId;//任务id
extern NSString *const WAEventParameterNameTaskName;//任务名称
extern NSString *const WAEventParameterNameTaskType;//任务类型
extern NSString *const WAEventParameterNameTaskStatus;//任务状态


//用户资料更新
extern NSString *const WAEventParameterNameNickName;//角色名称
extern NSString *const WAEventParameterNameVip;//vip等级
extern NSString *const WAEventParameterNameStatus;//状态
extern NSString *const WAEventParameterNameGameUserId;//游戏角色Id
extern NSString *const WAEventParameterNameBindGameGold;//绑定钻石
extern NSString *const WAEventParameterNameGameGold;//用户钻石数
extern NSString *const WAEventParameterNameFighting;//战斗力
extern NSString *const WAEventParameterNameRoleType;

//货币状况变更
extern NSString *const WAEventParameterNameGoldType;//货币类型
extern NSString *const WAEventParameterNameApproach;//变更途径
extern NSString *const WAEventParameterNameCurrentAmount;//当前货币数量
extern NSString *const WAEventParameterNameAmount;//变更货币数

// 获取登录方式之后
extern NSString *const WAEventParameterNameLoginWayCount; // 登录方式个数
extern NSString *const WAEventShowLoginWindow;    //打开登录框
extern NSString *const WAEventCall_Login_UI;//调用登录UI框
extern NSString *const WAEventShow_Login_Window_Success ;//UI框显示成功
extern NSString *const WAEventPrivacyClick ;//点击登录框的隐私协议

extern NSString *const WAEventOpenGameReview;    //游戏评分点击选项

extern NSString *const WAEventCMPResult;    //cmp 弹框结果
extern NSString *const WAEventFirebaseODM;    //firebase odm



// 进行登录之前、进行第三方渠道登录之后、进行WING平台登录之后
extern NSString *const WAEventParameterNamePlatformName; // 登录渠道名称
extern NSString *const WAEventParameterNameLoginStatus; //  登录状态
extern NSString *const WAEventParameterNameErrorMsg; //     错误信息

//支付类型
extern NSString *const WAValueForPaymentTypeApple;
extern NSString *const WAValueForPaymentTypeGoogle;
extern NSString *const WAValueForPaymentTypeFree;
extern NSString *const WAValueForPaymentTypeH5Platform;



extern NSString *const WAEvent_GHW_INVITE_LINK_GENERATE ;
extern NSString *const WAEvent_GHW_INVITE_LINK_LONG ;
extern NSString *const WAEvent_GHW_invite_link_share ;
extern NSString *const WAEvent_GHW_invite_attribution ;
extern NSString *const WAEvent_GHW_INVITE_ATTRIBUTION_SUCCESS ;

extern  NSString *const WAEvent_PARAM_INVITE_LINK_LONG ;
extern  NSString *const WAEvent_PARAM_INVITE_LINK_SHORT;
extern  NSString *const WAEvent_PARAM_SHARE_TYPE ;

extern NSString *const WAEvent_GHW_PAYMENT_CHANNEL_AD;
/*!
 @discussion WATrackProxy 该类用来做数据收集
 - - -
 */
@interface WATrackProxy : NSObject
/*!
 @discussion 该方法用来发送数据到各个渠道
 @param eventName 事件名称
 @param value 累加值
 @param params 参数
 */
+(void)trackWithEventName:(NSString *const)eventName valueToSum:(double)value params:(NSDictionary*)params;
/*!
 @discussion 该方法用来发送数据到指定渠道
 @param eventName 事件名称
 @param value 累加值
 @param params 参数
 @param platform 渠道
 */
+(void)trackWithEventName:(NSString *const)eventName valueToSum:(double)value params:(NSDictionary*)params platform:(NSString *const)platform;
/*!
 @abstract 获取collectionInfo
 */
+(NSString*)getCollectionInfo;

/*!
 @discussion 设置点击充值事件(WAEventInitiatedPayment)和充值完成事件(WAEventPayment)是否自动统计,默认为自动统计
 @param isAuto 是否自动统计事件
 */

+(void)autoTriggerAfterPayment:(BOOL)isAuto;
+(BOOL)getAutoTriggerAfterPayment;
+(void)checkParams:(NSDictionary*)params eventName:(NSString*)eventName;
@end
