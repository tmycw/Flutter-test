# 股票行情功能 · 实施完成说明

> 对应设计稿 **[STOCK_FEATURE_DESIGN.md](STOCK_FEATURE_DESIGN.md)**；本文记录落地实现与验证结果。
> 已完成提交，代码位于 `lib/features/stock/` 与 `lib/data/repositories/`。

## 一、已实现的决策（按你的确认）

| 决策点 | 确认结果 | 落地情况 |
|---|---|---|
| 默认标的 | 000625.SZ 长安汽车（A 股） | ✅ 冷启动默认写入自选：长安汽车 |
| 数据源 | 腾讯为主 + 东方财富可插拔备用 | ✅ `FallbackStockRepository` 自动降级 |
| 涨跌色 | A 股惯例（红涨绿跌） | ✅ `MarketColors` ThemeExtension 注入 |

## 二、新增文件清单

```
lib/core/encoding/          gbk_decoder.dart + io/web/stub 三端解码
lib/core/theme/app_theme.dart    + MarketColors（涨跌色扩展）
lib/data/models/            stock_quote.dart / watchlist_item.dart（freezed）
lib/data/repositories/      stock_repository.dart（抽象）
                            tencent_stock_repository.dart（主源）
                            eastmoney_stock_repository.dart（备源）
                            fallback_stock_repository.dart（降级）
                            mock_stock_repository.dart（Web/测试）
                            stock_symbols.dart（代码规范化）
lib/features/stock/         application/  → watchlist_controller / quote_controller
                            presentation/ → stock_screen / stock_card / add_stock_sheet
test/stock_test.dart        8 个新增测试
scripts/capture_screenshots.py  新增 ?page=stock 截图
```

修改的既有文件：`constants.dart`（+路由/存储键/默认标的）、`providers.dart`（+行情仓库注入）、`router.dart`（+第 5 个导航项）、`app_theme.dart`、`pubspec.yaml`（+dio/charset_converter/json）、`README.md`。

## 三、核心实现要点

**数据源与降级**：`stockRepositoryProvider` 在真机注入 `FallbackStockRepository([腾讯, 东方财富])`，任一源返回有效数据即用；全部失败抛错由 UI 显示重试。Web 端注入 `MockStockRepository`（实测 2026-12-04 快照），使截图/测试不依赖外网。

**GBK 编码**：腾讯接口返回 GBK 文本，`decodeGbk` 通过 Dart 条件导入分发——移动端走 `charset_converter` 平台通道，Web 端走浏览器原生 `TextDecoder('gbk')`，兜底 UTF-8 容错。上层完全不感知编码差异。

**状态与轮询**：`watchlistProvider` 管自选列表（shared_preferences 持久化，只存符号）；`quoteProvider` 管行情快照（15s 交易时段 / 5min 非交易时段轮询，失败保留上次成功数据不闪空白，`ref.onDispose` 取消定时器）。

**添加股票**：输入代码 → 400ms 防抖 → `lookup` 校验 → 展示识别结果 → 确认写入；自动去重、无效代码提示。

## 四、验证结果（全绿）

| 验证项 | 结果 |
|---|---|
| `flutter analyze` | No issues found（零 error / 零 warning） |
| `flutter test` | **11/11 通过**（原 3 + 新增 8：代码规范化、腾讯解析、Mock 快照、默认标的、接口一致性） |
| `flutter build web --release` | 构建成功（50M） |
| 行情页真实截图 | ✅ `/workspace/screenshots/04_stock.png`（长安汽车卡片数据完整、跌色绿色、5 项导航选中态正确） |
| 深色主题回归 | ✅ `/workspace/screenshots/06_home_dark.png`（深色背景正常、5 项导航无溢出） |

## 五、数据准确性

行情页展示的 6.29 / -0.10 / -1.56% / 今开 6.39 / 最高 6.40 / 昨收 6.39 / 最低 6.26 / 成交额 2.83 亿，来自 2026-12-04 收盘后的真实接口返回（当前为周日，接口自然返回上一交易日数据，UI 标注「已收盘 12-04 16:14」，不伪装实时）。

## 六、已知说明

- **Web 端用 Mock 数据**（截图/演示用途），真机 Android/iOS 走真实腾讯接口。这是刻意设计：让 Web 展示稳定可复现，真机才有实时行情。
- 提示词限制：本期只支持 A 股代码输入（6 位数字），中文名称搜索与港股/美股未纳入（架构已预留 `market` 字段可扩）。
- 非交易时段轮询降频到 5 分钟，减少无谓请求。
- 免责声明已在页面底部常驻显示。

> 行情数据来自公开网页接口，仅供学习演示，不构成任何投资建议。
