# 不买开发者账号、只想装到个人手机：iOS 安装方案

> 结论先说：**iOS 的硬性规则是所有 App 都必须被 Apple 认可的证书签名**。所以“完全不借助任何 Apple 账号”只有少数几条路（TrollStore / 企业签名商店 / 越狱），各有代价。
> 对个人自用这个 demo，最现实的是：**用你已有的免费 Apple ID（不需要 $99 开发者账号）+ 侧载工具**，7 天重签一次。
> 如果手机系统版本合适，**TrollStore 可以永久免签、完全不需要 Apple ID**。

## 一、方案对比

| 方案 | 需要 $99 开发者账号 | 需要你的 Apple ID | 有效期 | 需要电脑 | 稳定性 | 适合 |
|---|---|---|---|---|---|---|
| **Sideloadly**（推荐） | 否 | 是（免费账号即可） | 7 天，重签 | 是（首次/每周） | 高 | 最省事装自己的 IPA |
| **AltStore** | 否 | 是（免费账号即可） | 7 天，自动刷新 | 是（AltServer 需常开） | 高 | 已在用 AltStore 生态 |
| **SideStore** | 否 | 是（免费账号即可） | 7 天，手机端自动刷新 | 仅首次 | 中 | 不想每周插线，愿意折腾 |
| **TrollStore**（巨魔） | 否 | **否** | **永久** | 安装时需要 | 中（依赖系统漏洞） | 老系统/受支持版本 |
| 第三方企业签名商店 | 否 | **否** | 不定，可能掉签 | 否 | 低 | 临时尝鲜，别装敏感 App |
| Codemagic + 开发者证书 | **是** | 是 | 1 年 | 否 | 最高 | 正式分发、上架、给别人用 |

> Codemagic 官方文档明确：其 iOS 代码签名流程要求 **Apple Developer Program 会员**。所以走 Codemagic 出“正式可安装 IPA”绕不开 $99 年费；但走“未签名 IPA + 本地侧载”完全不需要。

## 二、推荐路线：Codemagic 出包 → Sideloadly 重签安装

### 1. 下载未签名 IPA

1. 用 GitHub 登录 https://codemagic.io ，接入 `tmycw/flutter` 仓库（配置类型选 `codemagic.yaml`）。
2. **Start new build** → 选择 `ios-verify` 工作流 → Start。
3. 构建成功后，在 Artifacts 下载 **`Runner-unsigned.ipa`**。

> 仓库中的 `codemagic.yaml` 已增加打包步骤：把构建出的 `Runner.app` 按标准 `Payload/Runner.app` 结构打成未签名 IPA。
> 这个 IPA **不能直接点开安装**，必须先经第二步重签。

### 2. 用 Sideloadly 签名并安装（Windows / macOS 通用）

1. 下载 Sideloadly：<https://sideloadly.io/>
2. Windows 需先安装 iTunes（提供设备驱动）；macOS 通常不用。
3. 数据线连接 iPhone → 手机上点“信任此电脑”。
4. **iOS 16 及以上**：先到 `设置 → 隐私与安全性 → 开发者模式` 打开开发者模式（会要求重启）。
5. 打开 Sideloadly，把 `Runner-unsigned.ipa` 拖进窗口。
6. 填入你的**免费 Apple ID** 账号和密码。注意以下几点：
   - **Sideloadly 不支持应用专用密码**（密码框下方明确提示 `App-specific passwords are not supported`），必须填 Apple ID 的**主密码**。
   - 账号如果是**中国大陆手机号注册**的，手机号前要加 `86`，且**不要带 `+` 和空格**：例如 `13800138000` 要填成 `8613800138000`。这是 `Login failed (-20970, hsc 200)` 的最常见原因。
   - 如果该账号有关联的 iCloud 邮箱（如 `13800138000@icloud.com`），也可以填邮箱格式。
   - 开了双重认证时，收到的 6 位验证码**直接接在密码后面**一起输入，不是单独一栏。
7. 点 **Start**，等待签名 + 安装完成。
8. **在手机上信任签名证书**（这一步和“开发者模式”是两回事，两个都要做）：
   - 打开 `设置 → 通用 → VPN 与设备管理`（旧版 iOS 叫“描述文件与设备管理”）。
   - 在 **开发者 App** 分类下，找到名字是**你 Apple ID**（邮箱或手机号）的那一项，点进去。
   - 点 **信任 “你的 Apple ID”**，弹窗再确认一次。
   - **iOS 18 及以上**：按钮文案是 **“允许并重新启动”**，按提示重启手机才生效。
   - 信任后回桌面重新打开 App 即可。
9. 7 天后重复第 5–8 步重新签名即可。Sideloadly 也提供自动刷新选项，但电脑需保持在线且设备可达。

> 注意：**网络要分两个阶段看**：
> - **电脑签名阶段**：Sideloadly 要连 Apple 服务器做登录和证书申请，国内网络经常超时/报 `-20970`。**实测配置稳定的 VPN/代理后即可成功**（这是本项目的实测结论）。高级选项里也可把「身份验证」切到 **Remote**、切换 Anisette 服务器。
> - **手机信任阶段**：iOS 要连 `ppq.apple.com` 验证证书，保持联网即可；若开着 VPN 反而显示“无法验证 App”，就临时关掉手机 VPN 再点信任。
> 同一证书只需信任一次，之后该证书签的所有 App 都能直接打开。

> 免费账号限制：每个 App 签名 **7 天**有效；同一时间最多 **3 个**侧载 App；Apple 还会限制每周新建 App ID 的数量。我们这个 demo 只占 1 个名额。

### 3. AltStore / SideStore 备选

- **AltStore**：电脑装 AltServer，由它把 AltStore 装进手机；之后在 AltStore 内点 `+` 选择 IPA 签名安装。AltServer 运行且电脑与手机同网时，会每 7 天通过 Wi-Fi 自动续签。适合已经接受“电脑偶尔要开着”的人。
- **SideStore**：AltStore 的开源分支，刷新在手机端完成，不用每周插电脑；安装时需 LocalDevVPN 等辅助工具。当前版本稳定性一般（历史上 0.6.4 曾被标记 DO NOT USE、0.7.0-alpha 出现过登录错误），动手前先看官方仓库最新 Release 说明，别在生产机上折腾。

## 三、真正零 Apple ID 的方案

### TrollStore（巨魔）—— 永久免签

利用 CoreTrust 漏洞让 App 获得系统级信任，**安装后永久有效、不吊销、不受 7 天和 3 个 App 限制，完全不需要 Apple ID**。

- **先查版本**：`设置 → 通用 → 关于本机` 看 iOS 版本。
- **支持范围**：历史上覆盖 iOS/iPadOS **14.0 beta 2 ~ 16.6.1**、16.7 RC(20H18)、17.0；社区在 2026 年发布的 2.1.1 宣称扩展到 **iOS 14.0 ~ 18.5 及部分更高 beta**。**iOS 26 不支持**。
- 支持范围会随 Apple 修补漏洞而变化，**以官方仓库 [opa334/TrollStore](https://github.com/opa334/TrollStore) 的最新 README 为准**。
- 版本不在支持范围就装不了，**不要为了装它去升级系统**。

### 第三方企业签名商店 —— 省事但有风险

如 Scarlet、TutuApp、AppValley、爱思助手签名等，上传 IPA 由平台用共享企业证书签名，手机上不需要你的 Apple ID。

- 风险 1：企业证书随时可能被 Apple 吊销，App 会集体闪退，恢复要看平台重新签。
- 风险 2：来源不明的 IPA 可能被篡改。**不要在侧载 App 里登录网银、主邮箱等重要账号。**
- 仅建议临时验证效果，不要作为长期方案。

## 四、这个项目怎么选

| 你的情况 | 建议 |
|---|---|
| 只想自己手机上看看效果，不想花钱 | Codemagic 下载 `Runner-unsigned.ipa` → Sideloadly + 免费 Apple ID 重签 → 7 天后续签 |
| 手机系统版本在 TrollStore 支持范围，愿意折腾 | TrollStore 一次安装，永久免签，全程不用 Apple ID |
| 想长期稳定地发给别人安装 | 只能走 $99 开发者账号 + Ad Hoc/TestFlight，见 `APPLE_SIGNING.md` 和 `CLOUD_BUILD.md` |

## 五、常见安装错误排查

### 提示“不受信任的开发者”，但开发者模式已经打开

这是**两个独立步骤**，开发者模式开了不算完，还必须单独信任签名证书：

1. `设置 → 通用 → VPN 与设备管理`（旧版叫“描述文件与设备管理”）。
2. 在 **开发者 App** 下找到名字是你 Apple ID 的项 → 点进去 → **信任 / 允许**。
3. iOS 18+ 文案是 **“允许并重新启动”**，必须重启手机才生效。
4. 保持联网（信任时要连苹果服务器验证证书）。若开着手机 VPN 导致“无法验证”，临时关掉再试。
5. 列表里**找不到**开发者 App：说明 App 没装成功或签名没生效，回到 Sideloadly 重新签一次；确认 Sideloadly 显示 `Done`。
6. 点了信任仍显示“无法验证”：证书可能已被吊销或过期，需用 Sideloadly 重新签名生成新证书。

> 只信任你自己 Apple ID 的描述文件。不要信任来源不明的开发者。

### `Login failed at init (-20970, hsc 200); Your account information was entered incorrectly`

Sideloadly 登录 Apple ID 失败，**账号或密码格式不对**，不是 IPA 的问题。按下面顺序查：

1. **手机号注册的账号**：前面必须加 `86`，不带 `+`、不带空格。如 `13800138000` → `8613800138000`。这是国内用户踩这个坑的最常见原因。
2. **填了应用专用密码**：Sideloadly 明确不支持，必须填 Apple ID 主密码（AltStore 才是用应用专用密码，别搞混）。
3. **开了双重认证**：6 位验证码要直接接在密码后面一起输入。
4. 确认账号没被锁定（去 https://iforgot.apple.com 检查），密码大小写/特殊字符没输错。
5. **网络问题（国内用户高频）**：Sideloadly 签名时要连 Apple 服务器，国内网络常超时导致此错。**实测配置稳定的 VPN/代理后登录成功**；也可在高级选项里把「身份验证」切到 **Remote**、切换 Anisette 服务器。注意这和“手机信任阶段”相反——那边若开了 VPN 验证失败要临时关掉。
6. 仍失败：建议换一个**邮箱注册的 Apple ID 小号**来签名，手机号账号在第三方签名工具里兼容性较差。

### `0xe8008001 ApplicationVerificationFailed`（Failed to verify code signature of .../Payload/Runner.app）

本质是 **iOS 在安装时校验 `Runner.app` 的代码签名没通过**。它不检查你的代码能不能跑，只检查签名是否合法、签名与包内容是否一致、证书/描述文件是否有效。

按概率从高到低排查：

1. **装的是未签名的 `Runner-unsigned.ipa`**（最常见）。Codemagic 的 `--no-codesign` 产物没有有效签名，直接拖进 iTunes / 爱思助手 / 3uTools 安装必然报这个错。**必须先经 Sideloadly / AltStore 用你的免费 Apple ID 重签，再装重签后的 IPA。**
2. **重签其实失败了但工具没提示**。检查 Sideloadly 日志是否出现 `Signed successfully` / `Done`；Apple ID 或主密码填错时，它可能生成了一个无效包。用正确的 Apple ID 主密码重签（Sideloadly 不支持应用专用密码）。
3. **Bundle ID 冲突**。设备上已有同 `com.tuma.flutterDemoApp` 的 App，且签名身份不同。在 Sideloadly 高级选项里改成唯一 Bundle ID（如 `com.tuma.flutterDemoApp.test01`）再签。
4. **IPA 损坏或结构异常**。重新从 Codemagic 下载一次；确认是标准 `Payload/Runner.app` 结构。
5. **用了第三方共享企业证书**。这类证书随时可能被 Apple 吊销，会报同样的错。改用自己免费 Apple ID 签名，不依赖共享证书。
6. **手机上残留旧包**。先卸载同 Bundle ID 的旧 App，再装新签名的包。

> 我们已把部署目标提升到 iOS 15.0，所以如果你手机是 iOS 14，会报的是 `DeviceOSVersionTooLow`（另一类错误），**不是** 0xe8008001——这条基本可以排除。
>
> 仍无法定位时，用 Mac 的“控制台”App 连上手机，看 `amfid` / `installd` 进程的报错，能精确定位是哪一级校验失败（证书链、摘要、entitlements）。

## 六、安全提醒

1. Sideloadly 需要 Apple ID 主密码才能签名（它明确不支持应用专用密码）；只从官网 `sideloadly.io` 下载工具，不要用在来历不明的签名软件上。若不愿提供主密码，改用 AltStore（它用应用专用密码）。
2. 侧载的 App 不要登录重要账号，尤其不要存支付信息。
3. 只对自己信任的 IPA 做签名分发；本项目源码和构建产物都在你的私有仓库里，来源可控。
