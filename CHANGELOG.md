### v1.5.0
**日期** 2026/11/25

**依赖** `TDRemoteConfig 1.3.4`（传递依赖 `ThinkingSDK 3.6.3`、`ThinkingDataCore 1.3.9`）、`TDContentUI 1.0.0`

**更新说明**

* 新增 Swift Package Manager 接入支持，自动引入 TDRemoteConfig、TDContentUI 及采集 SDK 依赖。
* 新增 TDContentUI 必需依赖，内置应用内任务触发后可自动展示消息，并上报曝光和按钮点击。
* 即时触发的图文弹窗标题和正文支持引用事件属性及默认值。通用回调中的 inAppMessage 可正确保留触发值里的引号、反斜杠和换行。
* 最低支持版本提升至 iOS 12。
* 内置应用内任务在任务测试或通道测试模式下使用调试通道上报回执。
* 同一事件命中多条任务时，按服务端下发顺序执行。
* 修复队列（Queue）模式下用户登出或切换账号后，排队弹窗的曝光和点击回执与触达回执归属账号不一致的问题。

### v1.4.4
**Date:** 2026/11/24

**Notes:**

* 修正正式包的二进制版本，使 Strategy 运行时版本与 Pod 版本一致

### v1.4.3
**Date:** 2026/11/23

**Notes:**

* 升级 TDRemoteConfig 正式依赖至 1.3.3，内部测试依赖至 1.3.3-test.1

### v1.4.2
**Date:** 2026/07/29

**Notes:**

* 升级 TDRemoteConfig 依赖至 1.3.1-test.3

### v1.2.0
**Date:** 2025/03/13

**Notes:**

* Improve SDK stability

### v1.0.0
**Date:** 2024/11/05

**Notes:**

* Release strategy SDK
