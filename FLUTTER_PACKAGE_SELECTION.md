# Flutter 3.44 组件选型清单

> 调研日期：2026-12-06。版本以 pub.dev / 官方源为准（截至 2026 年 10 月），结合 Flutter 3.44 / Dart 3.12 与 2026 社区实践整理。
>
> 标注说明：**✅ 推荐** = 该维度首选；**备选** = 特定场景可选；**⚠️ 避坑** = 已停更/弃用；**本项目** = 当前 Demo 的采用状态。

---

## 一、总览：生产级 App 的标准技术栈

| 维度 | 首选 | 备选 | 关键理由 |
|---|---|---|---|
| HTTP 网络 | `dio` | `http`（dart 官方） | 拦截器/超时/取消/进度；`http` 轻量但无内置超时和 4xx 抛错 |
| 声明式 API | `retrofit` | — | 注解生成类型安全客户端，配合 Dio |
| JSON 序列化 | `json_serializable` | `dart_mappable` | 编译期生成，杜绝手写 fromJson 错误 |
| 数据模型 | `freezed` | `equatable` | 不可变 + copyWith + 联合类型；equatable 是免 codegen 的轻量替代 |
| 状态管理 | `flutter_riverpod` | `flutter_bloc`、`signals` | Riverpod 编译期安全、无 BuildContext；Bloc 强契约可审计 |
| 依赖注入 | `get_it` + `injectable` | Riverpod 自带 | 服务定位器；注解自动生成注册代码 |
| 路由 | `go_router` | `auto_route` | 官方团队维护，深链/Web/守卫内置，Flutter Favorite |
| 本地 KV | `shared_preferences` | `flutter_secure_storage`（敏感） | 设置/开关；敏感信息用安全存储 |
| 本地对象/数据库 | `drift`（关系型）/ `hive_ce`（KV 对象） | `isar_community`、`sqflite` | 注意原版 hive/isar 已停更，见第五节 |
| 图片加载 | `cached_network_image` | `flutter_svg`（矢量） | 内存+磁盘缓存、占位图/渐现 |
| 图标字体 | Material/Cupertino 内置 | `lucide_icons`、`phosphor_flutter` | 内置够用；第三方风格更现代 |
| 加载动效 | `shimmer` | — | 骨架屏占位 |
| 日志 | `logger` | `talker` | 分级可读日志，替代 print |
| 崩溃/分析 | `sentry_flutter` / Firebase Crashlytics | — | 上线必备 |
| 权限 | `permission_handler` | — | 全平台权限申请 |
| 设备/包信息 | `device_info_plus` / `package_info_plus` | — | Plus 系列维护中，原版已弃 |
| 网络状态 | `connectivity_plus` | — | 同上 |
| 本地通知 | `flutter_local_notifications` | — | 定时/本地推送 |
| 日期国际化 | `intl` | — | 格式化 + l10n 基础 |
| 代码生成 | `build_runner` | — | freezed/json/retrofit/drift 共用引擎 |
| 资源引用 | `flutter_gen` | — | 类型安全引用资源，告别字符串路径 |
| SDK 版本锁定 | `fvm` | — | 项目级固定 Flutter 版本 |

---

## 二、网络 IO（重点）

### 2.1 HTTP 客户端：dio vs http

| 对比 | `dio` 5.11.1 ✅ | `http` 1.6.0 |
|---|---|---|
| 发布者 | flutter.cn | dart.dev（官方） |
| 4xx/5xx | **抛 `DioException`** | 不抛，需手动查 statusCode |
| 超时 | connect/send/receive/transform 全套 | 无内置，需 `Future.timeout` |
| 拦截器 | `Interceptor` / `QueuedInterceptor` | 需继承 `BaseClient` |
| 重试 | 核心包无（用 `dio_smart_retry`） | `RetryClient` 内置 |
| 取消 | `CancelToken` | `AbortableRequest`（1.5+） |
| 上传下载进度 | `onSendProgress` / `onReceiveProgress` | 无 |
| 平台原生栈 | `native_dio_adapter`（NSURLSession/Cronet） | `CupertinoClient` / `CronetClient` |

**结论**：少量 JSON 调用、想要 Dart 官方维护 → `http`；需要鉴权拦截器、上传下载进度、统一超时/取消 → **`dio`（绝大多数生产 App 的选择）**。

### 2.2 网络层配套包

| 包 | 版本 | 用途 | 维护 |
|---|---|---|---|
| `retrofit` | 4.10.0 | 注解生成类型安全 API 客户端 | 良好 ✅ |
| `retrofit_generator` | — | retrofit 代码生成器 | 良好 |
| `pretty_dio_logger` | — | 美化请求日志 | 一般 |
| `dio_cache_interceptor` | — | HTTP 缓存拦截器，遵守缓存指令 | 良好 |
| `dio_smart_retry` | — | 按可重试状态码自动重试 | 一般 |
| `fresh_dio` | — | Token 自动刷新 | 良好 |
| `dio_cookie_manager` | — | Cookie 管理 | 良好 |
| `native_dio_adapter` | — | 原生网络栈 + 证书锁定 | 良好 |
| `http_mock_adapter` | — | Dio 请求测试 mock | 一般 |

**生产网络层三件套**：`dio` + `retrofit` + `freezed`/`json_serializable`，配合自定义拦截器做鉴权、日志、Token 刷新（401 用 `QueuedInterceptor` 防并发刷新风暴）、错误映射为 sealed `Failure` 类型。

---

## 三、状态管理 / DI / 路由

| 类别 | 首选 | 版本参考 | 说明 |
|---|---|---|---|
| 状态管理 | `flutter_riverpod` + `riverpod_annotation` | Riverpod 3.x | 编译期安全、无需 BuildContext、`AsyncValue`、自动重试；新项目默认 |
| 状态管理（强契约） | `flutter_bloc` | 9.1.1 | 事件驱动、BlocObserver 可审计、复杂异步 |
| DI | `get_it` + `injectable` | — | 服务定位器 + 注解注册 |
| 路由 | `go_router` | **17.3.0**（Flutter Favorite，Pub 150/160） | 深链、ShellRoute、redirect 守卫、Web URL；团队标记 feature-complete，API 稳定 |
| 路由（代码生成） | `auto_route` | — | 注解生成类型安全路由，社区替代 |

---

## 四、数据模型 / 序列化 / 代码生成

| 包 | 用途 | 要点 |
|---|---|---|
| `freezed` + `freezed_annotation` 3.x | 不可变模型、联合类型、copyWith、值相等 | 复杂模型首选；sealed union 建模 API 状态 |
| `json_serializable` + `json_annotation` | JSON 序列化 | 编译期生成 `.g.dart`，杜绝手写错误 |
| `equatable` | 值相等（免 codegen） | freezed 太重时的轻量替代，Bloc 常用 |
| `build_runner` | 代码生成引擎 | freezed/json/retrofit/drift/riverpod 共用 |
| `flutter_gen` | 资源/字体/颜色类型安全引用 | 告别字符串路径 |
| `pigeon` | Flutter ↔ 平台类型安全通信 | 替代手写 MethodChannel |
| `ffigen` | FFI 绑定生成 | 调用 C/ObjC/Swift 库 |

**代码生成最佳实践**（Flutter Gems）：
1. 用 `build.yaml` 限制生成目录（如 `lib/models/`），大幅缩短 build_runner 时间；
2. **生成的 `.g.dart` / `.freezed.dart` 必须提交版本库**，别让 CI/新人重新生成；
3. JSON 解析别直接把 `dynamic` 丢给 UI，严格映射为类型化对象；后端常缺字段/发 null，模型要有默认值或可空类型。

---

## 五、本地存储（⚠️ 2026 避坑重点）

原版 **Hive 2.2.3（2022-06 停更）**、**Isar 3.1.0（2023-04 停更）** 已停滞；**Realm** 被 MongoDB 弃用（20.0 起移除 sync）。新项目请用活跃分支：

| 需求 | 推荐 | 版本 | 说明 |
|---|---|---|---|
| KV / 对象缓存 | `hive_ce` | 2.20.1+ | Hive 社区版，保留 v2 API，活跃维护；配 `hive_ce_flutter` |
| 关系型 / SQL | `drift` | 2.35.x | 类型安全 SQLite，编译期校验查询、迁移、响应式 `.watch()`；Flutter Favorite，Pub 160/160 |
| 纯 SQLite | `sqflite` | 2.4.4 | 底层 SQLite，维护中但慢；要类型安全请用 drift |
| NoSQL 对象库 | `isar_community` | 3.3.2+ | Isar v3 社区分支，活跃；文档型数据/全文检索；**注意 web 不在支持列表** |
| 设置/开关/token | `shared_preferences` | 2.5.6 | 简单 KV，活跃维护 |
| 敏感信息 | `flutter_secure_storage` | — | iOS Keychain / Android Keystore |
| 文档型替代 | `isar_plus` | 1.3.9 | 单维护者，活跃 |

**迁移路径**：hive→hive_ce（低）、isar→isar_community（低中）、换引擎如 isar→drift（重写数据层，按项目规划）。

---

## 六、UI / 组件库

### 6.1 基础 UI（官方优先）

- **Material 3**（`package:flutter/material.dart`）：应用壳、按钮、表单、导航、Dialog、BottomSheet 等，3.16 起默认。
- **Cupertino**（`package:flutter/cupertino.dart`）：iOS 风格控件与触觉反馈。
- 3.44 新增独立入口 `material_ui` / `cupertino_ui`（为拆包准备），短期不必改 import。

### 6.2 增强组件

| 类别 | 包 | 说明 |
|---|---|---|
| 网络图片 | `cached_network_image` ✅ | 内存+磁盘缓存、占位/错误图、渐现 |
| SVG | `flutter_svg` | 矢量图标/插画 |
| 骨架屏 | `shimmer` | 加载占位动效 |
| 图标 | `lucide_icons` / `phosphor_flutter` | 现代风格图标集（内置 Material 够用则不加） |
| 响应式 | `flutter_screenutil` / `responsive_framework` | 多屏尺寸适配 |
| 完整 UI Kit | `shadcn_ui` / `tdesign_flutter` / `getwidget` / `forui` | 见上一份《FLUTTER_344_BEST_PRACTICES.md》第六节 |

**原则**：一致性优先，别混用多套重型 UI kit；注意 tree shaking 与包体积；选前确认可深度定制。

---

## 七、设备 / 平台 / 运维

| 类别 | 包 | 说明 |
|---|---|---|
| 权限 | `permission_handler` | 全平台权限申请 |
| 设备信息 | `device_info_plus` | 型号/系统版本 |
| 包信息 | `package_info_plus` | 版本名/版本号 |
| 网络状态 | `connectivity_plus` | 连接类型与在线状态 |
| 本地通知 | `flutter_local_notifications` | 定时/渠道/动作 |
| 图片选择 | `image_picker` | 相机/相册 |
| 地图 | `google_maps_flutter` + `geolocator` | 地图与定位 |
| 视频 | `video_player` + `chewie` | 播放 + UI 控制面板 |
| 音频 | `just_audio` / `audioplayers` | 音频播放 |
| 相机 | `camera` / `camera_awesome` | 相机控制 |
| 分享 | `share_plus` | 系统分享 |
| 应用内购 | `purchases_flutter`（RevenueCat） | 订阅/内购 |
| 崩溃/监控 | `sentry_flutter` / Firebase Crashlytics | 上线必备 |
| 应用加固 | `freeRASP` | root/越狱/篡改/调试检测 |
| 深链 | `app_links` | 替代维护度低的 `uni_links` |

---

## 八、本项目（flutter_demo_app）选型建议

### 8.1 现状

- 纯静态数据 + `setState` 管理主题/导航，官方 Material 3 UI，**未引入任何第三方包**（除 `cupertino_icons`、`flutter_lints`）。

### 8.2 当前无需引入（避免过度设计）

- ❌ 不需要 dio/retrofit/freezed：没有网络请求和复杂模型。
- ❌ 不需要 Riverpod/Bloc/get_it：4 页 demo 用 `setState` 足矣。
- ❌ 不需要 go_router：底部导航 + 简单页面，`Navigator` 够用。

### 8.3 按场景渐进引入

| 当你要做… | 引入 |
|---|---|
| 接入真实 API | `dio` + `retrofit` + `freezed` + `json_serializable` |
| 加载网络图片 | `cached_network_image`（+ `shimmer` 骨架屏） |
| 持久化设置/主题 | `shared_preferences`（主题模式目前只在内存，重启丢失） |
| 页面增多/深链 | `go_router` |
| 共享状态复杂化 | `flutter_riverpod` |
| 上线监控 | `sentry_flutter` |
| 多端适配 | `flutter_screenutil` 或 `responsive_framework` |
| 统一多环境配置 | `--dart-define` + `fvm` 锁版本 |

### 8.4 立即可做的小改进（低风险）

- 主题持久化：用 `shared_preferences` 记住浅色/深色选择（当前切换重启即丢）。
- 类型安全资源：`flutter_gen`（当前无图片资源，收益暂小）。

---

## 九、避坑清单（2026）

| ❌ 别用 | 原因 | ✅ 替代 |
|---|---|---|
| `hive`（原版） | 2022 停更 | `hive_ce` |
| `isar`（原版） | 2023 停更，v4 难产 | `isar_community` / `isar_plus` |
| `realm` + sync | MongoDB 弃用，20.0 移除 sync | 其他本地库 + 自建同步 |
| `uni_links` | 维护度低 | `app_links` |
| `flutter_webview_plugin` | 已弃用 | `webview_flutter`（官方） |
| `firebase_dynamic_links` | Firebase 已弃用 | Branch.io / 自建深链 |
| `scoped_model` | 废弃 | Riverpod / ChangeNotifier |
| `get`（GetX）大规模用 | 运行时字符串查找、隐式全局单例、单维护者风险 | Riverpod / Bloc |
| `provider` 新项目 | 运行时查找、需 BuildContext | Riverpod（同心智模型，编译期安全） |

---

## 十、参考来源

1. [FlutterGo - http vs dio in 2026](https://fluttergo.ai/blog/flutter-http-vs-dio-2026)（版本/默认行为对比，核对至 2026-10-06）
2. [RedLineSoft - Dio Interceptors and Retrofit](https://blog.redlinesoft.net/posts/dio-retrofit-flutter-networking/)
3. [Flutter Gems - Dio packages](http://fluttergems.dev/dio/) / [Code Generator & Serialization](https://fluttergems.dev/code-generator-serialization) / [Routing](https://fluttergems.dev/routing) / [JSON](https://fluttergems.dev/json)
4. [DEV Community - Flutter local database maintenance check 2026](https://dev.to/stacklyn_labs/is-your-flutter-local-database-still-maintained-a-2026-check-4g37)
5. [BiDev - Hive/Isar/Drift/shared_preferences 2026](https://bidev.dev/blog/hive-isar-drift-shared-preferences-2026)
6. [publens - go_router 17.3.0](https://www.publens.co.in/package/go_router)（Pub Score 150/160，Flutter Favorite）
7. [SkillMD - Flutter Package Version Checker](https://skillmd.com/skills/tomevault-io/flutter-package-version-checker)（2026 分类推荐与弃用包清单）
8. [Medium - 5 Flutter packages 2026](https://medium.com/@umairsyedahmed282/5-flutter-packages-that-changed-my-workflow-in-2026-cec5d5064c38)
9. [CSDN/AtomGit - Flutter 核心插件生态思维导图](https://gitcode.csdn.net/6a2b60b410ee7a33f27b6fe6.html)

> 提示：包版本号会变化，引入前用 `flutter pub outdated --show-all` 和 pub.dev 页面核对最新稳定版、Pub Points（>100 较稳）与最近发布时间。
