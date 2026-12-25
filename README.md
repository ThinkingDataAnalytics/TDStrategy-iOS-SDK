# TDStrategy SDK for iOS
![output](https://user-images.githubusercontent.com/53337625/205621683-ed9b97ef-6a52-4903-a2c0-a955dddebb7d.png)

This is the [ThinkingData](https://www.thinkingdata.cn)™ SDK for iOS.

## Swift Package Manager

SwiftPM 接入需要 Swift tools 5.10 或以上版本，最低支持 iOS 12。

1. 在 Xcode 的 **File → Add Package Dependencies** 输入 `https://github.com/ThinkingDataAnalytics/TDStrategy-iOS-SDK.git`，选择包含 `Package.swift` 的版本。
2. 只需将 `TDStrategy` 产品添加到 App target。SwiftPM 会引入 TDRemoteConfig 1.3.4、TDContentUI 1.0.0 以及 ThinkingSDK 和 ThinkingDataCore，并嵌入 TDContentUI 动态框架及其资源。
3. 在 App target 的 **Other Linker Flags** 中保留 `$(inherited)` 并添加 `-ObjC`，确保静态库中的分类和运行时路由类被加载。避免通过 CocoaPods 或手动方式重复链接相同 SDK。

```swift
import TDStrategy

let settings = TDStrategySettings()
settings.popupStrategy = .single
print(TDStrategy.getSDKVersion())
```

## 应用内消息

TDStrategy 最低支持 iOS 12。通过 CocoaPods 安装时，会同时安装 TDRemoteConfig 和 TDContentUI。

在 Podfile 顶部按顺序添加以下源，在应用 target 中声明依赖。

```ruby
source 'https://github.com/ThinkingDataAnalytics/ThinkingDataSpecs.git'
source 'https://cdn.cocoapods.org/'

pod 'TDStrategy'
```

按原有方式初始化 Analytics、RemoteConfig 和 Strategy。静态集成 TDContentUI 时，请在宿主 target 的 `Other Linker Flags` 中加入 `-ObjC`，以加载 Strategy 在运行时查找的 Objective-C 类。

当 `channelType = 3`、`channelMsgType = "in_app"` 且任务内容含 `inAppMessage` 时，Strategy 接受字典或 JSON 字符串，将其转换为通用 `UIConfig`，再交给 TDContentUI 校验和展示。`image`、`image_text` 与布局名用下划线拼成模板 ID，`html` 仅支持 `modal` 布局，ID 为 `html`。`template.version`、`data`、`styles` 和 `behavior` 原样传递。普通通道仍通过 `tdStrategyDidTrigger:` 回调。

Strategy 通过 `te_ops_client_trigger_record` 上报送达（6）、实际曝光（14）及两个按钮槽位的点击（15、16）。测试任务的回执走 Analytics 调试通道。手动集成时若 Content UI 缺失，内置应用内任务会上报发送失败（5）。内置展示处理 `DISMISS` 和 `SUPPRESS_TODAY`。点击 `SUPPRESS_TODAY` 保留按钮回执并关闭弹窗，当前应用、项目和用户的同一任务在任务时区次日零点前停止展示。测试任务的点击只关闭本次预览。

配合支持 `actionHandlers` 的 Content UI 时，Content UI 负责执行 `WEB_URL`、`DEEP_LINK` 以及动作等待和关闭。Strategy 提供 `suppressToday` 处理器保存当日抑制，并根据 `onAction` 上报按钮点击。使用旧版 Content UI 时，Strategy 继续在点击回调里处理这些动作。

App 页面需要由目标 App 注册并处理相应的 URL Scheme。系统成功打开时按 `dismiss` 决定是否关闭弹窗，失败时保留当前弹窗。

联调可在 `_do_not_upload_to_github/DevelopProgram` 执行 `pod install` 后打开 `DevelopProgram.xcworkspace`。Demo 使用本地 Strategy 源码，自动安装 TestPodSpec 发布的 TDContentUI。联调默认使用与 Content UI Demo 相同的 `debug-appid` 和服务地址。`DevelopProgramTests` 覆盖原生与 HTML 弹窗和回执。
