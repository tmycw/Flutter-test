# Apple 签名材料准备指南

为云端打包可安装的 iOS IPA，需要准备 4 样东西。本指南按本项目参数编写（Bundle ID：`com.tuma.flutterDemoApp`）。

## 前置条件

- **Apple Developer 账号**：个人/公司均 $99/年。免费 Apple ID 无法生成 Distribution 证书，也不能用于云端签名打包。
- 目标：Ad Hoc 分发（装到指定测试机）或 App Store 分发（上架/TestFlight）。

## 四种材料总览

| 材料 | 格式 | 用途 | 获取方式 |
|------|------|------|----------|
| App ID | 字符串 | 标识应用 | Apple Developer 后台注册 |
| 分发证书 | `.p12`（含私钥） | 代码签名 | 由 `.cer` 导出 |
| 描述文件 | `.mobileprovision` | 绑定证书+App ID+设备 | 后台生成下载 |
| Team ID | 字符串 | 标识开发者账号 | 后台账户页查看 |

---

## 第 1 步：注册 App ID

1. 登录 [Apple Developer → Certificates, Identifiers & Profiles](https://developer.apple.com/account/resources/identifiers/list)
2. 左侧 **Identifiers** → 点 `+` → 选 **App IDs** → Continue
3. 类型选 **App**，描述填 `Flutter Demo`，Bundle ID 选 **Explicit**，填：
   ```
   com.tuma.flutterDemoApp
   ```
   > 必须与 `ios/Runner.xcodeproj/project.pbxproj` 中的 `PRODUCT_BUNDLE_IDENTIFIER` 完全一致，否则签名失败。
4. Capabilities 保持默认（本 Demo 无需推送/登录等特殊能力）→ **Register**

## 第 2 步：获取 Team ID

在 [Apple Developer 账户页](https://developer.apple.com/account/) 右上角，或 Membership 页面，找到 **Team ID**（形如 `ABC123DEFG`），记下来。

## 第 3 步：生成分发证书并导出 p12

### 有 Mac 的情况（标准方式）

1. **生成 CSR**：Mac 打开「钥匙串访问」→ 菜单「钥匙串访问」→「证书助理」→「从证书颁发机构请求证书」→ 填邮箱 → 选「存储到磁盘」→ 保存 `CertificateSigningRequest.certSigningRequest`
2. **申请证书**：开发者后台 **Certificates** → `+` → 选 **Apple Distribution**（iOS Distribution）→ Continue → 上传刚生成的 CSR → Continue → **Download** 得到 `distribution.cer`
3. **导出 p12**：双击 `.cer` 安装到钥匙串 → 在「钥匙串访问」中找到该证书（登录 → 我的证书）→ 右键「导出」→ 文件格式选 **个人信息交换 (.p12)** → 设置密码（记下来）→ 保存

### 无 Mac 的情况（当前环境）

用开源工具 `openssl` 在 Linux 上生成 CSR 和 p12：

```bash
# 1. 生成私钥
openssl genrsa -out private.key 2048

# 2. 生成 CSR
openssl req -new -key private.key -out CertificateSigningRequest.certSigningRequest \
  -subj "/emailAddress=你的邮箱@xxx.com/CN=Your Name/C=CN"

# 3. 把 CSR 上传到 Apple Developer 后台申请 Apple Distribution 证书，下载 distribution.cer

# 4. 把 .cer 转成 .pem
openssl x509 -in distribution.cer -inform DER -out distribution.pem

# 5. 打包成 p12（设置密码）
openssl pkcs12 -export -inkey private.key -in distribution.pem \
  -out distribution.p12 -name "Flutter Demo Distribution"
```

> 注意：第 3 步必须在 Apple Developer 后台网页操作（申请证书），这一步不需要 Mac。

## 第 4 步：生成描述文件（mobileprovision）

### Ad Hoc（装到指定测试机，推荐先做这个）

1. **注册测试设备**：后台 **Devices** → `+` → 填设备名称 + UDID（iPhone 上获取：设置 → 隐私与安全性 → 分析与改进 → 分析数据，找 `Apple-Device-Info` 文件里的 `DeviceIdentifier`；或用 Xcode/爱思助手读取）
2. **创建描述文件**：后台 **Profiles** → `+` → Distribution 下选 **Ad Hoc** → Continue
3. App ID 选 `com.tuma.flutterDemoApp` → Continue
4. 证书选第 3 步创建的 Apple Distribution 证书 → Continue
5. 勾选要安装的测试设备（UDID）→ Continue
6. 命名如 `Flutter Demo AdHoc` → **Generate** → **Download** 得到 `.mobileprovision`

### App Store（上架/TestFlight）

同上，第 2 步分发方式选 **App Store**，不需要选设备。

## 第 5 步：转成 base64（给 CI 用）

在 Linux/Mac 上：

```bash
base64 -w 0 distribution.p12 > cert_base64.txt
base64 -w 0 Flutter_Demo_AdHoc.mobileprovision > profile_base64.txt
```

得到两段长字符串，分别对应 `IOS_CERTIFICATE` 和 `IOS_PROVISIONING_PROFILE`。

## 第 6 步：配置到云端

### Codemagic（推荐）

应用 → **Environment variables** → 添加 4 个变量，勾选 **Secure**：

| 变量名 | 值 |
|--------|-----|
| `IOS_CERTIFICATE` | `cert_base64.txt` 内容 |
| `IOS_CERTIFICATE_PASSWORD` | 第 3 步设置的 p12 密码 |
| `IOS_PROVISIONING_PROFILE` | `profile_base64.txt` 内容 |
| `IOS_TEAM_ID` | 第 2 步的 Team ID |

然后在 `codemagic.yaml` 中增加签名脚本（见 `CLOUD_BUILD.md` 第五节第 4 步）。

### GitHub Actions

仓库 **Settings → Secrets and variables → Actions**，添加同名 4 个 Secret，工作流已内置签名逻辑。

## 常见问题

| 问题 | 原因/解决 |
|------|-----------|
| 免费 Apple ID 能打包吗？ | 不能。免费账号无 Distribution 证书，无法云端签名，只能 Xcode 个人签名真机调试 |
| 证书和 p12 的区别？ | `.cer` 是公钥证书，不含私钥；`.p12` 含私钥，云端签名必须用 p12 |
| Ad Hoc 能装多少设备？ | 每年每账号 100 台设备，需在后台注册 UDID |
| 描述文件报错 "no matching profile" | Bundle ID 或证书与描述文件不匹配，检查三处一致性 |
| p12 导入报错 | 密码错误，或证书与私钥不匹配（重新导出） |

## 安全检查清单

- 不要把 `.p12`、`.mobileprovision`、私钥 `.key` 提交到 Git 仓库
- base64 内容等同于原始文件，同样敏感
- 定期轮换证书（有效期通常 1 年）
