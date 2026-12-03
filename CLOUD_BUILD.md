# 云端自动打包 iOS IPA

本项目提供 GitHub Actions 云端打包方案，**无需自己有 Mac**，在 GitHub 托管的 macOS Runner 上自动编译并导出 IPA。

## 一、快速验证（无需证书，推荐先跑这个）

用于验证云端构建链路是否通畅。此模式只编译 App、不签名，产出未签名的 `.app`（不能安装，仅证明构建成功）。

1. 把项目推送到 GitHub 仓库。
2. 进入 **Actions** → 左侧选择 **Build iOS IPA (Cloud)** → **Run workflow**。
3. 勾选 **仅验证构建（无需证书，不出 IPA）**，点击运行。
4. 等待约 5–10 分钟，绿色成功后在 Artifacts 下载 `ios-unsigned-app`。

> 如果这一步失败，通常是 Flutter 版本或 CocoaPods 问题，与签名无关，好排查。

## 二、正式出包（产出可安装 IPA）

### 1. 准备签名材料（需要 Apple Developer 账号，$99/年）

在 [Apple Developer](https://developer.apple.com/account/) 完成：

1. **创建 App ID**：Bundle ID 填 `com.tuma.flutterDemoApp`（与工程一致，见 `ios/Runner.xcodeproj/project.pbxproj`）。
2. **创建证书**：Certificates → 创建 `Apple Distribution` 类型，下载 `.cer`，用钥匙串导出为 `.p12`（设置密码）。
3. **创建描述文件**：Profiles → 创建 `Ad Hoc`（真机安装）或 `App Store`（上架）类型，绑定上面的 App ID 与证书，下载 `.mobileprovision`。
4. 记下 **Team ID**（页面右上角，形如 `ABC123DEFG`）。

### 2. 生成 base64（在 Mac 终端执行）

```bash
base64 -i distribution.p12 -o cert_base64.txt
base64 -i profile.mobileprovision -o profile_base64.txt
```

### 3. 配置 GitHub Secrets

仓库 **Settings → Secrets and variables → Actions → New repository secret**，添加：

| Secret 名称 | 值 | 说明 |
|---|---|---|
| `IOS_CERTIFICATE` | `cert_base64.txt` 内容 | p12 的 base64 |
| `IOS_CERTIFICATE_PASSWORD` | 你设置的 p12 密码 | 同时用作临时 keychain 密码 |
| `IOS_PROVISIONING_PROFILE` | `profile_base64.txt` 内容 | 描述文件的 base64 |
| `IOS_TEAM_ID` | `ABC123DEFG` | Apple Team ID |
| `IOS_PROFILE_NAME`（可选） | 描述文件名称 | 不填则自动从文件读取 |

### 4. 触发打包

**Actions → Build iOS IPA (Cloud) → Run workflow**：

- `export_method` 选 `ad-hoc`（真机安装）、`app-store`（上架）或 `development`（开发机）。
- **不要**勾选"仅验证构建"。
- 也可以直接 `git tag v1.0 && git push --tags` 自动触发（默认 ad-hoc）。

构建成功后，在 Artifacts 下载 IPA 制品，用 Xcode / Apple Configurator / 蒲公英 / TestFlight 分发安装。

## 三、常见失败排查

| 现象 | 原因 | 解决 |
|---|---|---|
| `No signing certificate found` | p12 密码错或证书类型不对 | 确认用 `Apple Distribution` 证书，密码与 Secret 一致 |
| `provisioning profile doesn't match` | Bundle ID 或 Team ID 不符 | 确认 App ID 为 `com.tuma.flutterDemoApp`，Team ID 正确 |
| CocoaPods 安装失败 | 版本不兼容 | 已固定 `macos-14` + Flutter `3.0.0`，一般不会出现 |
| 部署目标过低 | 老 Xcode 模板 | 已将 `IPHONEOS_DEPLOYMENT_TARGET` 提升至 `12.0` |
| `verify-build` 成功但 `build-ipa` 失败 | 纯签名配置问题 | 对照上面表格检查 Secrets |

## 四、本地 Mac 打包（备选）

如果你有 Mac，可直接用脚本：

```bash
bash scripts/build_ios.sh ad-hoc YOUR_TEAM_ID "Your Profile Name"
# 产出: build/ios/ipa/Runner.ipa
```

或图形化：Xcode 打开 `ios/Runner.xcworkspace` → Product → Archive → Distribute App。

## 五、关于 Android 与截图

- Android release APK 已在本项目构建完成：`/workspace/flutter-demo-app-release.apk`（签名验证通过）。
- 功能运行截图见 `/workspace/screenshots/`（首页/组件库/发现/我的/深色主题），由 Web 版真实渲染生成。
- Web 截图脚本：`scripts/capture_screenshots.py`（需 `pip install playwright`，本地起 `python3 -m http.server 8899 -d build/web`）。
