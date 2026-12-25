//
//  WAAppTracking.m
//  WASDKDemo
//
//  Created by wuyx on 16/2/25.
//  Copyright © 2016年 WA. All rights reserved.
//

#import "WADemoAppTrackingView.h"
#import "WADemoUtil.h"
#import "WADemoButtonMain.h"
#import <Toast/Toast.h>
// 升级接口的事件对象：进服/创角走 V2，等级/用户资料走事件类，均一键上报
#import <WASdkIntf/WAUserImportEventV2.h>
#import <WASdkIntf/WAUserCreateEventV2.h>
#import <WASdkIntf/WALevelAchievedEvent.h>
#import <WASdkIntf/WAUserInfoUpdateEvent.h>

@interface WADemoAppTrackingView ()<UITextFieldDelegate>
// 公共输入：进服/创角等事件的必填参数，跨事件复用，避免每次手填
@property (nonatomic, strong) UITextField *gameUseridtextField;
@property (nonatomic, strong) UITextField *serverIdtextField;
@property (nonatomic, strong) UITextField *nicknametextField;
@property (nonatomic, strong) UITextField *leveltextField; //进服等级

@end


@implementation WADemoAppTrackingView

-(instancetype)initWithFrame:(CGRect)frame{
    self = [super initWithFrame:frame];
    if (self) {
        [self initBtnAndLayout];
    }
    return self;
}

// 输入框加边框与圆角，与白底按钮区分开
- (void)styleTextField:(UITextField *)textField placeholder:(NSString *)placeholder{
    textField.placeholder = placeholder;
    textField.text = @"";
    textField.borderStyle = UITextBorderStyleRoundedRect;
    textField.layer.borderColor = [UIColor lightGrayColor].CGColor;
    textField.layer.borderWidth = 1;
    textField.layer.cornerRadius = 5;
    textField.clipsToBounds = YES;
    textField.backgroundColor = [UIColor colorWithWhite:0.95 alpha:1];
    textField.returnKeyType = UIReturnKeyDone;
    textField.delegate = self;
}

-(void)initBtnAndLayout{
    NSMutableArray* btns = [NSMutableArray array];

    self.gameUseridtextField = [[UITextField alloc] init];
    [self styleTextField:self.gameUseridtextField placeholder:@"gameUserId(默认 gameuserid_001)"];
    self.gameUseridtextField.text = @"gameuserid_001";
    [btns addObject:self.gameUseridtextField];

    self.serverIdtextField = [[UITextField alloc] init];
    [self styleTextField:self.serverIdtextField placeholder:@"serverId(默认 serverid_001)"];
    self.serverIdtextField.text = @"serverid_001";
    [btns addObject:self.serverIdtextField];

    self.nicknametextField = [[UITextField alloc] init];
    [self styleTextField:self.nicknametextField placeholder:@"昵称(默认 昵称)"];
    self.nicknametextField.text = @"昵称";
    [btns addObject:self.nicknametextField];

    self.leveltextField = [[UITextField alloc] init];
    [self styleTextField:self.leveltextField placeholder:@"进服等级(默认 0)"];
    self.leveltextField.text = @"0";
    self.leveltextField.keyboardType = UIKeyboardTypePhonePad;
    [btns addObject:self.leveltextField];

    WADemoButtonMain* btn5 = [[WADemoButtonMain alloc]init];
    [btn5 setTitle:@"玩家等级增长" forState:UIControlStateNormal];
    [btn5 addTarget:self action:@selector(levelAchieve) forControlEvents:UIControlEventTouchUpInside];
    [btns addObject:btn5];

    WADemoButtonMain* btn6 = [[WADemoButtonMain alloc]init];
    [btn6 setTitle:@"创建游戏角色(V2)" forState:UIControlStateNormal];
    [btn6 addTarget:self action:@selector(userCreate) forControlEvents:UIControlEventTouchUpInside];
    [btns addObject:btn6];

    WADemoButtonMain* btn7 = [[WADemoButtonMain alloc]init];
    [btn7 setTitle:@"更新用户资料" forState:UIControlStateNormal];
    [btn7 addTarget:self action:@selector(userInfoUpdate) forControlEvents:UIControlEventTouchUpInside];
    [btns addObject:btn7];

    WADemoButtonMain* btn10 = [[WADemoButtonMain alloc]init];
    [btn10 setTitle:@"导入用户/进服(V2)" forState:UIControlStateNormal];
    [btn10 addTarget:self action:@selector(userImport) forControlEvents:UIControlEventTouchUpInside];
    [btns addObject:btn10];

    WADemoButtonMain* btn11 = [[WADemoButtonMain alloc]init];
    [btn11 setTitle:@"玩家任务信息" forState:UIControlStateNormal];
    [btn11 addTarget:self action:@selector(taskUpdate) forControlEvents:UIControlEventTouchUpInside];
    [btns addObject:btn11];

    WADemoButtonMain* btn12 = [[WADemoButtonMain alloc]init];
    [btn12 setTitle:@"玩家货币状况变更" forState:UIControlStateNormal];
    [btn12 addTarget:self action:@selector(goldUpdate) forControlEvents:UIControlEventTouchUpInside];
    [btns addObject:btn12];

    WADemoButtonMain* btn13 = [[WADemoButtonMain alloc]init];
    [btn13 setTitle:@"自定义事件" forState:UIControlStateNormal];
    [btn13 addTarget:self action:@selector(customEvent) forControlEvents:UIControlEventTouchUpInside];
    [btns addObject:btn13];

    WADemoButtonMain* btn14 = [[WADemoButtonMain alloc]init];
    [btn14 setTitle:@"完成新手任务" forState:UIControlStateNormal];
    [btn14 addTarget:self action:@selector(selfTutorialCompleted) forControlEvents:UIControlEventTouchUpInside];
    [btns addObject:btn14];

    WADemoButtonMain* btn15 = [[WADemoButtonMain alloc]init];
    [btn15 setTitle:@"点击充值" forState:UIControlStateNormal];
    [btn15 addTarget:self action:@selector(initiatedPayment) forControlEvents:UIControlEventTouchUpInside];
    [btns addObject:btn15];

    NSMutableArray* btnLayout = [NSMutableArray arrayWithArray:@[@1,@1,@1,@1,@1,@1,@1,@1,@1,@1,@1,@1,@1]];
    self.title = @"数据收集";
    self.btnLayout = btnLayout;
    self.btns = btns;
}

#pragma mark 升级接口：事件对象化上报，必填参数取顶部公共输入框
// 进服 ghw_user_import（V2：去掉 isFirstEnter，改为 level 入参）
- (void)userImport{
    [self dismissAllKeyboards];

    NSString *serverId = self.serverIdtextField.text;
    NSString *gameUserId = self.gameUseridtextField.text;
    NSString *nickname = self.nicknametextField.text;
    int level = [self.leveltextField.text intValue];

    WAUserImportEventV2 *event = [[WAUserImportEventV2 alloc] initWithServerId:serverId gameUserId:gameUserId nickname:nickname level:level];
    [event trackEvent];
    [self makeToast:[NSString stringWithFormat:@"已上报 进服(V2) level=%d",level]];
}

// 创角 ghw_user_create（V2：registerTime 由 SDK 内部生成，不再外部传入）
- (void)userCreate{
    [self dismissAllKeyboards];

    NSString *serverId = self.serverIdtextField.text;
    NSString *gameUserId = self.gameUseridtextField.text;
    NSString *nickname = self.nicknametextField.text;

    NSDictionary *optionalParameterDic = @{
        /*可选*/
        WAEventParameterNameVip:@10,                 //等级
        WAEventParameterNameRoleType:@"角色类型",     //角色类型
        WAEventParameterNameGender:@1,               //性别
        WAEventParameterNameStatus:@1,               //状态标识 -1锁定。 1未锁定
        WAEventParameterNameBindGameGold:@110,       //绑定钻石
        WAEventParameterNameGameGold:@100,           //用户钻石数
        WAEventParameterNameFighting:@100,           //战斗力
    };

    WAUserCreateEventV2 *event = [[WAUserCreateEventV2 alloc] initWithServerId:serverId gameUserId:gameUserId nickname:nickname optionalParameter:optionalParameterDic];
    [event trackEvent];
    [self makeToast:@"已上报 创角(V2)"];
}

// 更新用户资料 ghw_user_info_update
- (void)userInfoUpdate{
    [self dismissAllKeyboards];

    NSString *nickname = self.nicknametextField.text;

    NSDictionary *optionalParameterDic = @{
        /*可选*/
        WAEventParameterNameRoleType:@"角色类型",     //角色类型
        WAEventParameterNameVip:@10,                 //等级
        WAEventParameterNameStatus:@1,               //状态标识 -1锁定。 1未锁定
    };

    WAUserInfoUpdateEvent *event = [[WAUserInfoUpdateEvent alloc] initWithNickname:nickname optionalParameter:optionalParameterDic];
    [event trackEvent];
    [self makeToast:@"已上报 更新用户资料"];
}

// 等级增长 ghw_level_achieved
- (void)levelAchieve{
    [self dismissAllKeyboards];

    static int level = 0;
    level = level + 1;

    NSDictionary *optionalParameterDic = @{
        /*可选*/
        WAEventParameterNameScore:@10,
        WAEventParameterNameFighting:@600,
    };

    WALevelAchievedEvent *event = [[WALevelAchievedEvent alloc] initWithCurrentLevel:level optionalParameter:optionalParameterDic];
    [event trackEvent];
    [self makeToast:[NSString stringWithFormat:@"已上报 等级增长 level=%d",level]];
}

// 玩家任务信息 ghw_task_update：无表单，用预填默认参数直接上报
- (void)taskUpdate{
    [self dismissAllKeyboards];

    WAEvent *event = [[WAEvent alloc] init];
    event.defaultEventName = WAEventTaskUpdate;
    event.defaultParamValues = @{
        WAEventParameterNameTaskId:@"task_001",
        WAEventParameterNameTaskName:@"新手任务",
        WAEventParameterNameTaskType:@"main",
        WAEventParameterNameTaskStatus:@1,          //1开始 2完成 3领取 4失败
    };
    [event trackEvent];
    [self makeToast:@"已上报 玩家任务信息"];
}

// 玩家货币状况变更 ghw_gold_update：无表单，用预填默认参数直接上报
- (void)goldUpdate{
    [self dismissAllKeyboards];

    WAEvent *event = [[WAEvent alloc] init];
    event.defaultEventName = WAEventGoldUpdate;
    event.defaultParamValues = @{
        WAEventParameterNameGoldType:@1,            //1金币 2钻石
        WAEventParameterNameApproach:@"task",       //变更途径
        WAEventParameterNameAmount:@100,            //变更数量
        WAEventParameterNameCurrentAmount:@1000,    //变更后余额
    };
    [event trackEvent];
    [self makeToast:@"已上报 玩家货币状况变更"];
}

// 自定义事件 ghw_custom_event：无表单，直接上报
- (void)customEvent{
    [self dismissAllKeyboards];

    WAEvent *event = [[WAEvent alloc] init];
    event.defaultEventName = @"custom_event_name";
    [event trackEvent];
    [self makeToast:@"已上报 自定义事件"];
}

// 新手教程完成 tutorial_completed：无表单，直接上报
- (void)selfTutorialCompleted{
    [self dismissAllKeyboards];

    WAEvent *event = [[WAEvent alloc] init];
    event.defaultEventName = WAEventSelfTutorialCompleted;
    [event trackEvent];
    [self makeToast:@"已上报 新手事件"];
}

// 点击充值 ghw_initiated_payment：无表单，直接上报
- (void)initiatedPayment{
    [self dismissAllKeyboards];

    [WATrackProxy trackWithEventName:WAEventInitiatedPayment valueToSum:0 params:@{WAEventParameterNamePaymentType:WAValueForPaymentTypeApple}];
    [self makeToast:@"已上报 点击充值"];
}

- (void)dismissAllKeyboards {
    [self endEditing:YES];
}

- (BOOL)textFieldShouldReturn:(UITextField *)textField{
    [textField resignFirstResponder];
    return YES;
}

@end
