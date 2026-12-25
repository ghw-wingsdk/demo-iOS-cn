//
//  WAAPStoreKit2Pay.h
//  WAApV2Impl
//
//  StoreKit 2 引擎适配层：对外接口与 WAApImpl 模块的 WAAPIapSingleton2 保持一致（同名类、同名方法）。
//  由本模块 WAAPPay 直连调用；游戏侧与 WASdkIntf 对外接口零变化，WAApV2Impl 与 WAApImpl 二选一集成。
//

#import <Foundation/Foundation.h>
#import <StoreKit/StoreKit.h>
#import <WASdkIntf/WASdkIntf.h>

NS_ASSUME_NONNULL_BEGIN

@interface WAAPStoreKit2Pay : NSObject

+ (instancetype)shareInstance;

- (void)init4Iap;
- (void)startRunAppleTransactionObserve;
- (void)clean4Iap;
- (void)fetchProductInformations:(NSDictionary *)waProducts inventoryDelegate:(id<WAInventoryDelegate>)delegate;
- (void)payWithProductId:(NSString *)productId extInfo:(NSString *)extInfo delegate:(id<WAPaymentDelegate>)delegate;
- (void)paySub:(NSString *)subProductId extInfo:(NSString *)extInfo delegate:(id<WAPaymentDelegate>)delegate;
- (void)checkFinishTransactions;
- (void)getChannelProductsChannel:(NSString *)channel callBackBlock:(void(^)(NSArray *channelProductsArray,NSError *error))callBackBlock;
- (void)restore;
- (void)restoreWithCompletion:(void(^)(NSError * _Nullable error))completion;
- (void)hasSubOfferAccess:(nullable NSString *)subProductId
               completion:(void (^)(BOOL hasAccess, NSError *_Nullable error))completion;
- (void)openSubscriptionManager:(void(^)(NSError *_Nullable error))callBackBlock;
- (void)presentCodeRedemptionSheet:(void(^)(NSError *_Nullable error))callback;

/// 查询当前用户是否为 App 预订购（Pre-order）用户：StoreKit 2 AppTransaction.preorderDate 非空即预购（iOS 16+）
/// preorderDate 为预订购时间（秒级时间戳，非预购/查询失败为 0）；appTransactionId 为 App 下载交易唯一标识，可作预购用户主键/流水号
/// iOS < 16 回调失败错误
- (void)checkPreorderUserWithCompletion:(void(^)(BOOL isPreorder, NSTimeInterval preorderDate, NSString *_Nullable appTransactionId, NSError *_Nullable error))completion;

/// 用户订阅状态查询（后台接口，与引擎无关，与 v1 getSubStatus 行为一致）
- (void)getSubStatus:(nullable NSString *)subProductId
       callBackBlock:(void(^)(NSArray<WASubscriptionStatus *> *_Nullable statusList, NSError *_Nullable error))callBackBlock;
@end

NS_ASSUME_NONNULL_END
