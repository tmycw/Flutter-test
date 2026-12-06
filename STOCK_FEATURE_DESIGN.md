# 股票行情功能设计方案

> 状态：**设计稿（待确认后实施）** · 基于 Flutter 3.44.9 现有分层架构
> 目标：新增「行情」页，默认展示**长安汽车（000625.SZ）**，支持自行添加股票。

---

## 一、需求确认与范围

### 1.1 「中国长安」对应的标的

「中国长安汽车集团有限公司」是 2025 年成立的央企母公司，**本身没有公开交易的股票**。其旗下在 A 股上市的主体是：

| 项目 | 值 |
|---|---|
| 证券简称 | 长安汽车 |
| 代码 | **000625.SZ**（深交所主板） |
| 公司全称 | 重庆长安汽车股份有限公司 |
| B 股 | 200625.SZ（长安B，同一公司） |
| 行情接口代码 | `sz000625` |

**设计默认项：`sz000625`，展示名「长安汽车」。** 若你实际想看的是 B 股或其他标的，实施前改一个常量即可。

> 注意：港股 `01173.HK` 是「威高国际」，**不是**长安汽车，不要误用。

### 1.2 本期范围

| 做 | 不做 |
|---|---|
| 行情列表（现价、涨跌额、涨跌幅、最高/最低、成交量/额） | K 线图 / 分时图 |
| 添加股票（代码输入 → 校验 → 自动回填名称） | 交易下单 |
| 下拉刷新 + 定时轮询（可暂停） | 股价提醒 / 推送 |
| 本地保存自选列表 | 财务数据 / 研报 |
| 非交易时段标识 + 数据时间戳 | 港股/美股（架构预留，本期不接） |

---

## 二、数据源选型（已实测）

四个候选源在本环境实测，结论如下：

| 数据源 | 协议 / 编码 | 实测结果 | 免 Key | 批量 | 结论 |
|---|---|---|---|---|---|
| **腾讯财经** `qt.gtimg.cn` | 文本 `~` 分隔 / **GBK** | ✅ 200，数据完整 | ✅ | ✅ 一次多只 | **✅ 主数据源** |
| 东方财富 `push2.eastmoney.com` | JSON / UTF-8 | ⚠ 本网络 502 | ✅ | ✅ | 备用（JSON 更好解析） |
| 新浪财经 `hq.sinajs.cn` | 文本 `,` 分隔 / GBK | ❌ `Forbidden`（反爬） | ✅ | ✅ | 弃用 |
| Tushare / AkShare | REST / Python | 需注册或需 Python 运行时 | ❌ | — | 弃用（不适合 App 内嵌） |

### 2.1 为什么选腾讯

- **实测唯一稳定可用**：`https://qt.gtimg.cn/q=sz000625` 返回完整 49 字段。
- **CORS 开放**：响应头 `access-control-allow-origin: *`，Web 端也能直连，便于截图与调试。
- **无需 Key / 无需 Referer**，个人学习用途零门槛。
- **批量查询**：`q=sz000625,sh600519,hk00700` 一次请求拿全部自选股，天然适配列表页。
- **字段丰富**：除基础行情外还带换手率、市值、振幅、时间戳。

### 2.2 必须解决的编码问题

腾讯返回 `Content-Type: text/html; charset=GBK`。Dart 的 `dart:convert` **不支持 GBK**，直接按 UTF-8 解码会导致中文股票名乱码。

**解决方案：在 Repository 层做平台分支解码**

```
移动端 → dio(ResponseType.bytes) → charset_converter 包（调用系统 GBK 解码）
Web 端 → fetch ArrayBuffer → 浏览器原生 TextDecoder('gbk')
```

对上层只暴露一个 `decodeGbk(List<int> bytes)` 抽象，UI 与 Provider 完全不感知编码差异。

### 2.3 合规边界

> 该接口是网页公开数据，仅用于**个人学习 / 演示**。设计里内置：轮询间隔 ≥ 15 秒、失败退避、禁止高频抓取、页面显著位置标注「数据仅供参考，不构成投资建议」。不做商业分发。

---

## 三、API 契约（基于实测 000625 返回）

实测返回示例（截取）：

```
v_sz000625="51~长安汽车~000625~6.29~6.39~6.39~447739~...~20261204161430~-0.10~-1.56~6.40~6.26~...";
```

字段映射（`~` 分隔，索引从 0 开始）：

| 索引 | 含义 | 示例 | 映射到模型 |
|---|---|---|---|
| 1 | 股票名称 | 长安汽车 | `name` |
| 2 | 代码 | 000625 | `code` |
| 3 | **现价** | 6.29 | `price` |
| 4 | 昨收 | 6.39 | `previousClose` |
| 5 | 今开 | 6.39 | `open` |
| 6 | 成交量（手） | 447739 | `volume` |
| 30 | 时间戳 | 20261204161430 | `quotedAt` |
| 31 | **涨跌额** | -0.10 | `change` |
| 32 | **涨跌幅 %** | -1.56 | `changePercent` |
| 33 | 最高 | 6.40 | `high` |
| 34 | 最低 | 6.26 | `low` |
| 36 | 成交额（万） | 28251 | `turnover` |
| 37 | 换手率 % | 0.54 | `turnoverRate` |
| 38 | 市盈率 | 57.77 | `peRatio` |
| 45 | 总市值（亿） | 623.52 | `marketCap` |

**解析规则**：`v_代码="..."` → 去掉外层引号 → `split('~')` → 按索引取值 → 数字字段 `double.tryParse`，失败置 `null` 而非崩溃。

**时间语义**：`20261204161430` 表示 2026-12-04 16:14:30（最近交易日收盘后）。当前是周日，接口自然返回上一个交易日数据——UI 要展示这个时间戳并标注「已收盘」，不能显示成「实时」。

---

## 四、架构设计（融入现有分层）

### 4.1 目录结构

在现有 `core / data / features` 三层里新增一个 feature，**不改动已有四个页面**：

```
lib/
├── core/
│   ├── constants.dart                 # + 新增行情路由常量、默认股票常量
│   └── encoding/
│       └── gbk_decoder.dart           # 平台分支解码抽象（mobile/web）
├── data/
│   ├── models/
│   │   ├── stock_quote.dart           # + .freezed.dart（freezed 不可变行情）
│   │   └── watchlist_item.dart        # + .freezed.dart（自选股条目）
│   ├── repositories/
│   │   ├── stock_repository.dart      # 抽象（依赖倒置）
│   │   ├── tencent_stock_repository.dart  # 真实实现
│   │   └── mock_stock_repository.dart     # Web/测试降级实现
│   └── providers.dart                 # + 新增 3 个 provider
└── features/
    └── stock/                         # ← 新增 feature
        ├── application/
        │   ├── watchlist_controller.dart   # 自选列表增删 + 持久化
        │   └── quote_controller.dart       # 轮询刷新 + 退避
        └── presentation/
            ├── stock_screen.dart           # 行情列表页
            ├── stock_card.dart              # 单只股票卡片
            └── add_stock_sheet.dart         # 添加股票底部弹层
```

### 4.2 依赖方向

```
Presentation (stock_screen)
      │ ref.watch
      ▼
Application (quote_controller / watchlist_controller)
      │ 调用抽象
      ▼
Data 抽象 (StockRepository)  ←── 注入
      │ 实现
      ▼
TencentStockRepository ── dio ── GBK 解码 ── 腾讯 API
      ▲
      └── Web / 测试时 override 为 MockStockRepository
```

与现有 `contentRepositoryProvider` 的注入模式**完全一致**，未来换东方财富只需新增一个实现并改 provider 一处。

### 4.3 新增依赖

| 包 | 用途 | 版本约束 |
|---|---|---|
| `dio` | HTTP 客户端（支持 bytes 响应、超时、拦截器） | `^5.11.0` |
| `json_annotation` | 为 freezed 模型加 JSON 支持（备用源） | `^4.9.0` |
| `charset_converter` | 移动端 GBK 解码 | `^2.1.0` |
| `json_serializable` | 代码生成（dev） | `^6.9.0` |

> 不引入 Riverpod 注解生成器：`StockQuote` 用 `@freezed` + `@JsonSerializable` 即可，与现有模型保持一致。

---

## 五、数据模型

```dart
@freezed
abstract class StockQuote with _$StockQuote {
  const factory StockQuote({
    required String code,          // 000625
    required String name,          // 长安汽车
    required String market,        // sz / sh / hk
    double? price,                 // 现价
    double? previousClose,
    double? open,
    double? high,
    double? low,
    double? change,                // 涨跌额
    double? changePercent,         // 涨跌幅 %
    int? volume,                   // 手
    double? turnover,              // 万元
    double? turnoverRate,
    double? peRatio,
    double? marketCap,             // 亿
    required DateTime quotedAt,    // 行情时间
    required bool isTrading,       // 是否交易时段（UI 标识）
  }) = _StockQuote;
}

@freezed
abstract class WatchlistItem with _$WatchlistItem {
  const factory WatchlistItem({
    required String symbol,   // 标准键：sz000625
    required String alias,    // 用户备注名，可等于 name
    required int sortOrder,
  }) = _WatchlistItem;
}
```

**设计要点**：行情数据与自选配置**分离**。`WatchlistItem` 只存代码和顺序（持久化到 `shared_preferences`），`StockQuote` 是每次拉取的瞬时数据，不落盘——避免展示过期价格。

---

## 六、Repository 层

```dart
abstract class StockRepository {
  /// 一次拉取多只股票，保持传入顺序
  Future<List<StockQuote>> fetchQuotes(List<String> symbols);

  /// 校验代码是否存在，返回规范化的名称/市场，供添加时使用
  Future<StockQuote?> lookup(String input);
}
```

**`lookup` 的输入容错**：

| 用户输入 | 规范化为 |
|---|---|
| `000625` | `sz000625`（6 开头→sh，其余→sz） |
| `sz000625` | `sz000625` |
| `600519` | `sh600519` |
| `长安汽车` | 本期不支持中文搜索，提示输入代码 |

校验逻辑：调用 `fetchQuotes`，若返回的 `name` 为空或价格全为 null → 判定无效代码，UI 提示「未找到该股票」。

**失败策略**：

- 单只失败不影响整批（返回该只 `price = null` 的占位对象，UI 显示「—」）
- 连续失败 3 次 → 退避到 60 秒，并在页面顶部显示「行情获取失败，点击重试」
- 保留上一次成功结果作为缓存显示，左上角标注「上次更新 xx:xx」，不显示成实时

---

## 七、状态管理

```dart
// 1. 自选列表：持久化 + 增删改
final watchlistProvider =
    AsyncNotifierProvider<WatchlistController, List<WatchlistItem>>(...);

// 2. 行情：定时轮询，交易时段 15s / 非交易时段 5min
final quotesProvider =
    AsyncNotifierProvider<QuoteController, List<StockQuote>>(...);

// 3. 单只详情（未来详情页用）
final quoteFamilyProvider =
    FutureProvider.family<StockQuote, String>((ref, symbol) async {...});
```

**轮询控制**：`QuoteController` 内部用 `Timer.periodic`，根据当前时间与 `isTrading` 动态调整间隔；页面 `dispose` 时取消 Timer。下拉刷新调用 `ref.invalidate(quotesProvider)` 强制立即拉取。

**默认数据**：`WatchlistController` 首次启动（无持久化记录）时写入默认项 `sz000625`，满足「默认可以查看中国长安」。

---

## 八、UI 设计

### 8.1 导航

底部导航由 4 项扩为 **5 项**，在「发现」和「我的」之间插入「行情」：

```
[首页] [组件] [发现] [行情] [我的]
```

`go_router` 新增路由 `/stock`，`AppConstants.routeStock = '/stock'`，截图脚本 `?page=stock` 同步支持。

### 8.2 页面结构

```
┌─────────────────────────────────┐
│  行情          [已收盘 12-04]   │  ← AppBar：标题 + 市场状态徽标
├─────────────────────────────────┤
│  我的自选            [+ 添加]   │  ← SectionHeader + 添加按钮
├─────────────────────────────────┤
│ ┌─────────────────────────────┐ │
│ │ 长安汽车        000625      │ │
│ │                             │ │
│ │  6.29        -0.10  -1.56%  │ │  ← 涨绿跌红（A 股惯例）
│ │  ─────────────────────────  │ │
│ │  今开 6.39  最高 6.40       │ │
│ │  昨收 6.39  最低 6.26       │ │
│ │  成交额 2.83亿  换手 0.54%  │ │
│ │          [删除]             │ │
│ └─────────────────────────────┘ │
│ ┌─────────────────────────────┐ │
│ │ （更多自选卡片…）            │ │
│ └─────────────────────────────┘ │
├─────────────────────────────────┤
│ 数据仅供参考，不构成投资建议     │  ← 合规声明，常驻底部
└─────────────────────────────────┘
```

### 8.3 添加股票交互

点击「+ 添加」→ 弹出 BottomSheet：

1. 输入框提示「输入股票代码，如 600519」
2. 输入 ≥ 6 位数字时自动触发 `lookup`（防抖 400ms）
3. 展示识别结果卡片：「长安汽车 · 000625.SZ · 现价 ¥6.29」+ 「确认添加」按钮
4. 确认后写入 `watchlistProvider`，关闭弹层，列表刷新
5. 重复添加提示「已在自选中」；无效代码提示「未找到，请检查代码」

### 8.4 视觉规范

- **涨跌色**：A 股惯例——涨用红色、跌用绿色（与美股相反），通过 `ThemeExtension` 定义 `positive / negative` 色，跟随明暗主题。
- **数字字体**：`fontFeatures: [FontFeature.tabularFigures()]`，保证刷新时数字不跳动。
- **状态标识**：顶部徽标显示「交易中 / 已收盘 / 数据延迟」，配合时间戳。
- **加载态**：首次加载用骨架屏；刷新时 AppBar 小型进度条，不清空列表。

---

## 九、完整交互流程

**首次打开（默认状态）**

```
启动 → WatchlistController 检测无记录 → 写入 sz000625
     → QuoteController 拉取 → 显示长安汽车卡片
     → 顶部显示「已收盘」+ 数据时间（因当前是周日）
```

**添加一只股票**

```
点「+」→ 输入 000001 → 防抖 lookup → 显示「平安银行 000001.SZ」
→ 确认 → 持久化 → 重新拉取 → 列表新增卡片
```

**下拉刷新 / 定时刷新**

```
交易时段每 15s / 非交易时段每 5min 自动拉取
失败 → 保留上次数据 + 标注更新时间 → 连续失败退避
```

---

## 十、边界与异常清单

| 场景 | 处理 |
|---|---|
| 非交易时段 / 周末 | 显示最后交易日数据 + 「已收盘」+ 时间戳，不伪装实时 |
| 停牌 | 接口仍返回昨收，`change = 0`，显示「停牌」标识 |
| 无效代码 | `lookup` 返回 null，提示检查代码，不写入列表 |
| 网络失败 | 保留上次缓存 + 错误条 + 重试按钮，不显示空白页 |
| 重复添加 | 按 `symbol` 去重，提示已在自选中 |
| 删除最后一只 | 允许为空，显示空状态引导「添加第一只股票」 |
| GBK 中文乱码 | 平台分支解码；Web 用 `TextDecoder('gbk')` |
| 接口字段缺失 | `tryParse` 失败置 null，UI 显示「—」，不崩溃 |
| 高频请求 | 轮询间隔硬下限 15s，失败退避，防封 IP |

---

## 十一、实施步骤（确认后执行）

| 阶段 | 内容 | 验证 |
|---|---|---|
| 1 | 加依赖 + 生成 freezed 模型 | `pub get` + `build_runner` |
| 2 | 实现 GBK 解码抽象 + TencentStockRepository | 单测解析实测返回串 |
| 3 | 实现三个 Provider + 默认股票 + 持久化 | Controller 单测 |
| 4 | 实现行情页 / 卡片 / 添加弹层 + 路由 + 底导 | `analyze` + `test` |
| 5 | Web 构建 + 截图脚本加 `?page=stock` | 真实截图目检 |
| 6 | 更新文档 + 提交推送 | Codemagic 云端构建待用户触发 |

**预计改动**：新增约 12 个 Dart 文件，修改 4 个既有文件（constants / providers / router / README），不触碰现有四个页面业务逻辑。

---

## 十二、验收标准

- [ ] 冷启动默认显示长安汽车（000625.SZ）行情卡片
- [ ] 现价 / 涨跌 / 涨跌幅与接口返回一致
- [ ] 添加 `600519` 能识别为贵州茅台并加入列表
- [ ] 重启 App 后自选列表仍在（持久化生效）
- [ ] 下拉刷新能更新数据，断网时显示缓存与错误提示
- [ ] 非交易时段显示「已收盘」与数据时间
- [ ] Web 端 `?page=stock` 截图正常，中文不乱码
- [ ] `flutter analyze` 零问题、`flutter test` 全通过

---

## 十三、待你确认的三个决策点

1. **默认标的**：确认是 `000625.SZ 长安汽车`（A 股）？还是 `200625.SZ 长安B`？
2. **数据源**：确认用**腾讯接口**为主（实测可用）？还是坚持东方财富 JSON（本网络 502，但国内手机可能可通）？我倾向腾讯 + 东方财富备用的可插拔设计。
3. **涨跌颜色**：按 A 股惯例（**红涨绿跌**）还是国际惯例（绿涨红跌）？默认按 A 股。

确认后我直接按上述方案实施，完成后给出真实运行截图。

---

> **免责声明**：行情数据来自公开网页接口，可能有延迟或中断，仅供学习演示，不构成任何投资建议。
