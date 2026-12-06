# Flutter 实验室 · Demo App

一个基于 **Flutter 3.44.9 / Material 3** 的跨平台演示应用，包含首页、组件库、发现、**行情**、我的五个页面，支持明暗主题切换与持久化，并提供实时股票行情查看（默认长安汽车 000625.SZ，可自行添加）。

> **架构**：已按最佳实践完成 feature-first + clean layers 重构（Riverpod + go_router + freezed + Repository），详见 **[REFACTORING.md](REFACTORING.md)**。
>
> 最佳实践与组件选型调研：[FLUTTER_344_BEST_PRACTICES.md](FLUTTER_344_BEST_PRACTICES.md) · [FLUTTER_PACKAGE_SELECTION.md](FLUTTER_PACKAGE_SELECTION.md)

## 功能

- **首页**：渐变欢迎卡片、快捷功能入口、最近活动列表
- **组件库**：按钮、开关、复选框、滑块、下拉选择、分段控件、进度条、对话框等交互演示
- **发现**：支持关键词搜索与分类筛选的内容卡片
- **行情**：股票实时行情，默认展示**长安汽车 000625.SZ**，支持输入代码添加自选、下拉刷新、交易时段自动轮询；腾讯财经主源 + 东方财富备用自动降级，红涨绿跌（A 股惯例）。详见 **[STOCK_FEATURE_DESIGN.md](STOCK_FEATURE_DESIGN.md)**
- **我的**：外观模式切换（浅色/深色/跟随系统）、应用信息

## 环境要求

- Flutter 3.44.9+（Dart 3.12+）
- Android：JDK 17、Android SDK（platform-tools / platforms;android-33 / build-tools;33.0.2）
- iOS：macOS + Xcode + CocoaPods

## 本地运行

```bash
flutter pub get
flutter run
```

## Android 打包

项目已配置 release 签名（密钥库位于 `android/app/keystore/demo-release.jks`，密码见 `android/key.properties`）。

```bash
# 常规环境
flutter build apk --release
# 输出: build/app/outputs/flutter-apk/app-release.apk

flutter build appbundle --release
# 输出: build/app/outputs/bundle/release/app-release.aab
```

**本沙箱环境的特殊构建方式**：由于 Google Storage 在本网络下 TLS 握手失败，已经把 Flutter engine 产物镜像到本地 Maven 仓库 `/opt/flutter-maven`（由 `android/flutter.jar` 拆分生成），构建时需指定：

```bash
export FLUTTER_STORAGE_BASE_URL="file:///opt/flutter-maven"
export ANDROID_HOME=/opt/android-sdk JAVA_HOME=/usr/lib/jvm/java-17-openjdk-amd64
flutter build apk --release
```

> 正式上架前请替换为你自己的签名密钥，并妥善保管 `key.properties` 与 `.jks`（不要提交到公开仓库）。

## iOS 打包

iOS 原生打包必须在 **macOS + Xcode** 环境下进行，Linux 无法生成 IPA。工程配置已完备（Bundle ID：`com.tuma.flutterDemoApp`，显示名：Flutter 实验室）。

在有 macOS 的机器上执行：

```bash
# 方式一：使用脚本（需先填入你的 Apple Developer Team ID）
bash scripts/build_ios.sh ad-hoc YOUR_TEAM_ID

# 方式二：手动
cd ios && pod install --repo-update && cd ..
flutter build ios --release
# 然后用 Xcode 打开 ios/Runner.xcworkspace，Archive → Distribute
```

脚本会自动归档并导出 IPA 到 `build/ios/ipa/Runner.ipa`。

### 云端自动打包（推荐，无需 Mac）

**首选 Codemagic**（免费账号每月 500 分钟 macOS M2，私有仓库可用）：仓库已内置 `codemagic.yaml`，用 GitHub 登录 Codemagic → Add application 选 `tmycw/flutter` → Start new build 选 `ios-verify`，即可云端编译并产出可侧载的未签名 IPA。

GitHub Actions 方案（`.github/workflows/build-ios.yml`）也可用于**公开仓库**或**付费账号**；免费账号私有仓库无法分配 macOS Runner（实测秒级取消）。

完整步骤、配置说明与排障见 **[CLOUD_BUILD.md](CLOUD_BUILD.md)**。

两种模式：

| 模式 | 是否需要证书 | 产物 | 用途 |
|------|--------------|------|------|
| 快速验证 / 侧载 | 否 | 未签名 `.app` + `Runner-unsigned.ipa` | 验证构建链路；下载后用免费 Apple ID 重签装个人手机 |
| 正式出包 | 是 | 可安装 `.ipa` | 真机安装 / TestFlight / 上架 |

正式出包需在仓库 Secrets 配置 `IOS_CERTIFICATE`(.p12 base64)、`IOS_CERTIFICATE_PASSWORD`、`IOS_PROVISIONING_PROFILE`(base64)、`IOS_TEAM_ID`。触发方式：Actions 手动运行，或 `git tag v1.0 && git push --tags`。

> 如何准备这 4 样签名材料？见 **[APPLE_SIGNING.md](APPLE_SIGNING.md)**（含无 Mac 环境下用 openssl 生成 p12 的方法）。
>
> **不想买 $99 开发者账号、只想装到自己手机？** 见 **[INSTALL_MANUAL.md](INSTALL_MANUAL.md)**（端到端完整安装手册：云端出包 → Sideloadly 签名 → 手机信任 → 7 天续签，国内网络/VPN 实测通过）。方案对比与深入排障见 **[NO_APPLE_ID_INSTALL.md](NO_APPLE_ID_INSTALL.md)**。

## 功能运行截图

`/workspace/screenshots/` 下为由 Web 版真实渲染生成的截图（手机视口 390×844，2x 高清）：

| 文件 | 内容 |
|------|------|
| `01_home.png` | 首页（渐变卡片 / 快捷入口 / 活动列表） |
| `02_components.png` | 组件库（按钮 / 开关 / 滑块 / 分段 / 下拉） |
| `03_discover.png` | 发现（搜索 / 分类筛选 / 内容卡片） |
| `04_profile.png` | 我的（主题设置 / 应用信息） |
| `05_home_dark.png` | 首页深色主题 |

生成脚本：`scripts/capture_screenshots.py`（Playwright）；Web 版支持 `?page=home\|components\|discover\|profile&theme=light\|dark` 查询参数。

## 签名密钥说明

| 文件 | 用途 |
|------|------|
| `android/key.properties` | Android 签名配置（密码、别名、路径） |
| `android/app/keystore/demo-release.jks` | Android release 密钥库 |
| `ios/ExportOptions.plist` | iOS 导出配置（Ad-hoc / App Store） |

> 注意：当前密钥为演示用途的自签名证书，仅用于测试安装。
