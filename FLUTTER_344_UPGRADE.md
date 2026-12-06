# Flutter 3.44 升级与 iOS 27 闪退修复说明

## 一、iOS 27 下打开闪退的原因

**根因：iOS 27 / Xcode 27 强制要求 UIScene 生命周期，而项目原来用的 Flutter 3.0.0（2022 年）完全不支持。**

时间线：

| 时间 | 事件 |
|---|---|
| 2025-06 (WWDC25) | Apple 宣布：iOS 26 之后的下一个大版本，用最新 SDK 构建的 UIKit App 必须采用 UIScene 生命周期，否则**启动即失败** |
| 2025-11-12 | Flutter 3.38 加入 UIScene 支持（实验性） |
| 2026-02-11 | Flutter 3.41：UIScene 成为默认，CLI 对未修改的 AppDelegate 自动迁移 |
| 2026-09-14 | Xcode 27 发布（含 iOS 27 SDK），未迁移的 Flutter App 启动闪退 |

项目原来的配置全都命中了闪退条件：

- Flutter **3.0.0**，无 UIScene 支持
- `AppDelegate.swift` 用旧的 `@UIApplicationMain`，插件注册在 `didFinishLaunchingWithOptions`
- `Info.plist` 没有 `UIApplicationSceneManifest`
- 部署目标曾被新 Xcode 拒绝（已提前升到 15.0）

> 这不是“偶发闪退”，而是系统级的硬性要求：**用 Xcode 27 构建 + 没迁移 UIScene = 必定启动失败**。

## 二、升级到 Flutter 3.44 稳定版

选择 **Flutter 3.44.9**（Dart 3.12.2），理由：

- 属于 3.44 稳定版系列的最新补丁版
- UIScene 已是默认且自动迁移成熟（3.41+ 就默认支持）
- 比 3.0 落后 4 年的 API 全部对齐
- 云端 Codemagic 免费额度可用

### 版本对照

| 项目 | 升级前 | 升级后 |
|---|---|---|
| Flutter | 3.0.0 (2022-05) | **3.44.9** (2026-08) |
| Dart | 2.17.0 | **3.12.2** |
| SDK 约束 | `>=2.17.0 <3.0.0` | `>=3.0.0 <4.0.0` |
| cupertino_icons | ^1.0.2 | ^1.0.8 |
| flutter_lints | ^2.0.0 | ^6.0.0 |

## 三、本次改动清单

### iOS UIScene 迁移（解决闪退的核心）

1. **`ios/Runner/AppDelegate.swift`**
   - `@UIApplicationMain` → `@main`
   - 遵循 `FlutterImplicitEngineDelegate`
   - 插件注册移到 `didInitializeImplicitFlutterEngine(_:)`

2. **`ios/Runner/SceneDelegate.swift`**（新增）
   - 继承 `FlutterSceneDelegate`，按 Flutter 3.44 官方模板

3. **`ios/Runner/Info.plist`**
   - 加入 `UIApplicationSceneManifest`（含 `UISceneDelegateClassName = $(PRODUCT_MODULE_NAME).SceneDelegate`）
   - 加入 `UIApplicationSupportsIndirectInputEvents`

4. **`ios/Runner.xcodeproj/project.pbxproj`**
   - 把 SceneDelegate.swift 加入 PBXBuildFile / PBXFileReference / group / Sources 四处引用

### Dart 代码适配（Flutter 3.44 API）

| 文件 | 改动 |
|---|---|
| `lib/app_theme.dart` | `CardTheme` → `CardThemeData`（2 处，否则编译 error） |
| `lib/screens/*.dart` | `withOpacity(x)` → `withValues(alpha: x)`（18 处） |
| `lib/screens/components_screen.dart` | `DropdownButtonFormField.value` → `initialValue`；`surfaceVariant` → `surfaceContainerHighest` |
| `lib/screens/profile_screen.dart` | `RadioListTile` 的 `groupValue`/`onChanged` → 用 `RadioGroup` 包裹 |

### 构建配置

- **`codemagic.yaml`**：`flutter: 3.0.0` → `flutter: 3.44.9`
- **`pubspec.yaml` / `pubspec.lock`**：SDK 约束与依赖升级
- **`.gitignore`**：Flutter 3.44 自动清理了重复条目

## 四、验证结果

| 验证项 | 结果 |
|---|---|
| `flutter pub get` | ✅ 21 个依赖成功升级 |
| `flutter analyze` | ✅ No issues found（零 error、零 warning） |
| `flutter test` | ✅ 1/1 通过 |
| `flutter build web --release` | ✅ 构建成功 |

> iOS 真机构建在 Codemagic 云端进行（沙箱是 Linux 无 Xcode）。升级后用 `ios-verify` 工作流重新出包，新包采用 UIScene 生命周期，即可在 iOS 27 下正常启动。

## 五、重新出包与安装

1. 推送本分支后，去 Codemagic **Start new build → ios-verify**（Flutter 3.44.9）。
2. 下载新的 `Runner-unsigned.ipa`。
3. 按 `INSTALL_MANUAL.md` 用 Sideloadly 重签安装。
4. iOS 27 下冷启动验证：能打开首页、4 个页面和主题切换正常，即闪退问题已解决。

## 六、注意

- App Store Connect 从 2027 年 4 月起强制要求用 iOS 27 SDK（Xcode 27）构建；本次升级到 3.44 + UIScene 已提前满足该要求。
- SideStore 等手机端自签工具与 UIScene 无关，安装流程不变。
- 若云端构建报与 CocoaPods / SwiftPM 相关的错，可在 `codemagic.yaml` 里显式指定 `cocoapods: default`（当前已配置）。
