# 云端自动打包 iOS IPA

本项目提供云端打包方案，**无需自己有 Mac**。

> **重要：推荐用 Codemagic（见第五节）**
> GitHub Actions 的 macOS Runner 属于付费分钟（10 倍倍率），免费账号的**私有仓库**无法分配 macOS Runner——实测构建会在 3 秒内取消且不分配机器。公开仓库虽然是免费的，但需要把代码公开。
> **Codemagic 免费账号每月提供 500 分钟 macOS M2 额度，私有仓库也能用**，是目前最合适的免费云端 iOS 构建方案。请优先看第五节。

## 一~四：GitHub Actions 方案（需付费额度或公开仓库）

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
| `undefined method 'exists?' for class File`（Podfile 第 33 行） | Flutter 3.0 的 `podhelper.rb` 用了 Ruby 2.x 的 `File.exists?`，Ruby 3.2+ 已移除；Codemagic 新 Xcode 自带新 Ruby | `ios/Podfile` 顶部已加 `File.exists?` 兼容别名，且位于 `require podhelper` 之前；确保云端拉取的是最新代码 |
| 部署目标过低（支持范围 15.0~27.x，项目却写 12.0/11.0/9.0） | 新 Xcode 最低只支持 iOS 15，Flutter 3.0 模板仍是老值 | 已将 Runner 工程、`Podfile`、`AppFrameworkInfo.plist` 统一提升到 **15.0**，并在 `post_install` 里强制覆盖所有 Pods target |
| 提示 “requires a selected Development Team” | `--no-codesign` 构建失败时 Flutter 的通用提示，**不是根因** | 忽略它，往上翻找真正的 error（如 deployment target / Podfile 报错） |
| `verify-build` 成功但 `build-ipa` 失败 | 纯签名配置问题 | 对照上面表格检查 Secrets |

## 四、本地 Mac 打包（备选）

如果你有 Mac，可直接用脚本：

```bash
bash scripts/build_ios.sh ad-hoc YOUR_TEAM_ID "Your Profile Name"
# 产出: build/ios/ipa/Runner.ipa
```

或图形化：Xcode 打开 `ios/Runner.xcworkspace` → Product → Archive → Distribute App。

## 五、Codemagic 云端构建（推荐 ✅ 免费可用）

Codemagic 是 Flutter 官方生态的 CI（由 Flutter 工具公司 Nevercode 出品），**免费账号每月 500 分钟 macOS M2 额度，私有仓库可用**，无需信用卡。

### 1. 接入项目

1. 打开 https://codemagic.io ，用 GitHub 账号登录并授权。
2. **Add application** → 选择 `tmycw/flutter` 仓库 → 配置类型选 **codemagic.yaml**（不是 Workflow Editor）。
3. Codemagic 会自动读取仓库根目录的 `codemagic.yaml`。

### 2. 触发构建

进入应用 → **Start new build** → 选择 `ios-verify` 工作流 → Start。

### 3. 配置说明（`codemagic.yaml`）

当前 `ios-verify` 工作流为**无签名验证模式**：

| 项目 | 配置 |
|------|------|
| 机器 | `mac_mini_m2`（免费额度内） |
| Flutter | `3.0.0`（与项目一致） |
| 步骤 | `flutter pub get` → `pod install` → `flutter build ios --release --no-codesign` → 校验 Runner.app |
| 产物 | 未签名 `Runner.app`（证明云端编译链路通畅，不能安装） |
| 缓存 | pub-cache + Pods，加速后续构建 |

### 4. 后续产出可安装 IPA

当你备好 Apple 签名材料后，在 Codemagic 里：

1. **Environment variables** 添加 4 个变量（勾选 "Secure"）：
   - `IOS_CERTIFICATE`（p12 的 base64）
   - `IOS_CERTIFICATE_PASSWORD`
   - `IOS_PROVISIONING_PROFILE`（mobileprovision 的 base64）
   - `IOS_TEAM_ID`
2. 在 `codemagic.yaml` 增加签名脚本：导入证书与描述文件到临时 keychain，然后把构建命令改为 `flutter build ipa --release --export-options-plist=ios/ExportOptions.plist`。
3. 产物加 `build/ios/ipa/*.ipa`。

### 5. 不买开发者账号、只想装自己手机？

见 `NO_APPLE_ID_INSTALL.md`：可用 `ios-verify` 产出的未签名 IPA，配合 Sideloadly / AltStore 与**免费 Apple ID** 重签安装（7 天有效、无需 $99）；或按系统版本用 TrollStore 永久免签（完全不用 Apple ID）。

### 6. 为什么 GitHub Actions 不行（实测记录）

| 验证项 | 结果 |
|--------|------|
| workflow_dispatch 触发 | ✅ 成功入队 |
| PAT 权限（repo/workflow） | ✅ 齐全 |
| Ubuntu runner | ✅ 正常分配运行 |
| **macOS runner** | ❌ 3 秒内取消，从不分配 runner |

结论：GitHub 免费账号私有仓库不提供 macOS runner（macOS 按 10 倍分钟计费，需付费或绑定支付方式）。故推荐 Codemagic。

## 六、关于 Android 与截图

- Android release APK 已在本项目构建完成：`/workspace/flutter-demo-app-release.apk`（签名验证通过）。
- 功能运行截图见 `/workspace/screenshots/`（首页/组件库/发现/我的/深色主题），由 Web 版真实渲染生成。
- Web 截图脚本：`scripts/capture_screenshots.py`（需 `pip install playwright`，本地起 `python3 -m http.server 8899 -d build/web`）。
