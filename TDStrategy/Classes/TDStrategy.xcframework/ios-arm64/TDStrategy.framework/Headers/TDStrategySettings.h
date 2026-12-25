//
//  TDStrategySettings.h
//  TDStrategy
//
//  Created by 杨雄 on 2024/5/30.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

typedef NS_OPTIONS(NSUInteger, TDStrategyMode) {
    TDStrategyModeNormal = 0,
    TDStrategyModeDebug = 1,
};

/// 应用内消息的展示策略。枚举值与 Content UI 展示接口一致。
typedef NS_ENUM(NSInteger, TDStrategyPopupStrategy) {
    TDStrategyPopupStrategyQueue = 0,  // 依次弹出，默认值。
    TDStrategyPopupStrategySingle = 1, // 当前弹窗退场前收到的新请求直接跳过。
    TDStrategyPopupStrategyStack = 2,  // 叠加弹窗，顶层关闭后恢复下层。
};

@interface TDStrategySettings : NSObject
@property (nonatomic, assign) TDStrategyMode mode;
/// 控制内置应用内消息的展示，默认为 Queue。
@property (nonatomic, assign) TDStrategyPopupStrategy popupStrategy;
@property (nonatomic, copy) NSString *appId;
@property (nonatomic, copy) NSString *serverUrl;

@end

NS_ASSUME_NONNULL_END
