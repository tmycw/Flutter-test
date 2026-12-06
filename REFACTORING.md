# Flutter Demo 全面重构说明

> 重构日期：2026-12-06。基于《FLUTTER_344_BEST_PRACTICES.md》与《FLUTTER_PACKAGE_SELECTION.md》的调研结论，对 Demo 进行 feature-first + clean layers 架构重构。

## 一、重构前后对比

| 维度 | 重构前 | 重构后 |
|---|---|---|
| 架构 | 扁平目录，`lib/screens/` + 全局 `data.dart` | **feature-first + clean layers**（core / data / features） |
| 状态管理 | `setState` 管理全局主题与导航 | **Riverpod 3.x**：Notifier 管主题/发现页状态 |
| 路由 | `MaterialApp.home` + `IndexedStack` + 手写导航 | **go_router** + `ShellRoute` 底部导航常驻 |
| 数据模型 | 手写普通类 + 全局 const 列表 | **freezed 不可变模型**（自动生成 copyWith / 值相等） |
| 数据访问 | UI 直接引用全局常量 | **Repository 抽象 + 内存实现 + Provider 注入** |
| 主题持久化 | ❌ 重启即丢失 | ✅ **shared_preferences** 持久化 |
| 组件复用 | 各页面重复写标题/SnackBar | `SectionHeader` / `SnackbarExt` 抽取复用 |
| 测试 | 1 个冒烟测试 | 3 个测试（冒烟 + Controller 逻辑 + Repository） |

## 二、新目录结构

```
lib/
├── main.dart                              # 入口：ProviderScope 包裹
├── app/
│   ├── app.dart                           # DemoApp：MaterialApp.router + 主题初始化
│   └── router.dart                        # go_router 配置 + ShellRoute 导航外壳
├── core/                                  # 横切关注点
│   ├── constants.dart                     # 常量集中（路由/参数/存储键）
│   ├── theme/
│   │   ├── app_theme.dart                 # Material 3 主题令牌
│   │   └── theme_controller.dart          # 主题 Notifier + 持久化
│   └── ui/
│       ├── section_header.dart            # 通用区块标题
│       └── snackbar_ext.dart              # SnackBar 扩展
├── data/                                  # 数据层
│   ├── models/                            # freezed 不可变模型（含生成文件）
│   │   ├── feature_item.dart (+ .freezed.dart)
│   │   ├── discover_item.dart (+ .freezed.dart)
│   │   └── activity_item.dart (+ .freezed.dart)
│   ├── repositories/
│   │   ├── content_repository.dart        # 抽象接口（依赖倒置）
│   │   └── in_memory_content_repository.dart  # 静态数据源实现
│   └── providers.dart                     # DI 注入点
└── features/                              # 功能域（feature-first）
    ├── home/presentation/home_screen.dart
    ├── components/presentation/components_screen.dart
    ├── discover/
    │   ├── application/discover_controller.dart  # ViewModel：搜索/筛选
    │   └── presentation/discover_screen.dart
    └── profile/presentation/profile_screen.dart
```

## 三、关键改动详解

### 3.1 分层与依赖方向

遵循 `Presentation → Domain ← Data` 的依赖倒置原则：

- **View**（`presentation/`）：只负责展示与转发事件，通过 `ref.watch` 读状态
- **ViewModel**（`application/` + `theme_controller`）：承载业务逻辑，如发现页搜索/筛选
- **Data**（`data/`）：`ContentRepository` 抽象 + `InMemoryContentRepository` 实现，UI 依赖抽象而非具体实现

未来换成网络 API 只需新增 `RemoteContentRepository` 并在 `contentRepositoryProvider` 处 override，UI 零改动。

### 3.2 状态管理（Riverpod 3.x）

| Provider | 类型 | 职责 |
|---|---|---|
| `themeModeProvider` | `NotifierProvider` | 主题模式 + 持久化 + URL 参数覆盖 |
| `discoverControllerProvider` | `NotifierProvider` | 搜索词、分类筛选、过滤结果计算 |
| `contentRepositoryProvider` | `Provider` | 依赖注入仓库实例 |

局部瞬时状态（组件页开关/滑块）按官方建议保留 `StatefulWidget + setState`，不过度上升到全局。

### 3.3 主题持久化（修复重启丢失）

`ThemeModeController.initialize()` 的优先级：

1. Web URL 的 `?theme=light|dark|system`（保持截图脚本兼容）
2. `shared_preferences` 保存的偏好
3. 默认 `ThemeMode.system`

切换主题时 `setThemeMode()` 同步更新状态并写入本地存储。

### 3.4 路由与 URL 兼容

- `go_router` 声明式路由，4 个页面路径：`/`、`/components`、`/discover`、`/profile`
- `ShellRoute` 让底部导航跨页面常驻，切页不重建 shell
- Web 端读取 `?page=home|components|discover|profile` 定位初始页 → **截图脚本无需改动**

### 3.5 截图脚本适配（CanvasKit 渲染器）

Flutter 3.44 移除 HTML renderer，仅剩 CanvasKit/SkWasm，内容绘制在 `<canvas>` 上，`flt-glass-pane` 仅作容器（不可见）。因此修正 `scripts/capture_screenshots.py`：

- 等待条件：`flt-glass-pane` → `canvas`（visible）
- Chromium 参数：加 `--enable-unsafe-swiftshader --use-angle=swiftshader`（CPU 渲染环境）

## 四、验证结果（全部通过）

| 验证项 | 结果 |
|---|---|
| `flutter pub get`（国内镜像） | ✅ 107 个依赖解析成功 |
| `dart run build_runner build` | ✅ 生成 3 个 freezed 文件 |
| `flutter analyze` | ✅ No issues found |
| `flutter test` | ✅ 3/3 通过（冒烟 + Controller 过滤 + Repository） |
| `flutter build web --release` | ✅ 构建成功 |
| 截图脚本 5 张截图 | ✅ 全部生成，4 页 + 深色主题渲染正确 |

截图文件：`/workspace/screenshots/01_home.png` ~ `05_home_dark.png`

## 五、新增依赖

| 包 | 版本 | 用途 |
|---|---|---|
| `flutter_riverpod` | ^3.0.0 | 状态管理 + DI |
| `riverpod_annotation` | ^3.0.0 | Riverpod 注解 |
| `go_router` | ^17.0.0 | 声明式路由 |
| `shared_preferences` | ^2.5.0 | 主题持久化 |
| `freezed_annotation` | ^3.0.0 | 不可变模型注解 |
| `build_runner` / `freezed` / `riverpod_generator` | dev | 代码生成 |

## 六、后续可演进方向（未做，避免过度设计）

- 接入真实 API：新增 `RemoteContentRepository` + `dio`/`retrofit`
- 深链与鉴权守卫：go_router 的 `redirect`
- 上线监控：Sentry / Crashlytics
- qlint 强化：`very_good_analysis`

## 七、生成文件说明

`*.freezed.dart` 是代码生成产物，**已提交到仓库**（遵循最佳实践：避免 CI/新人重复运行 build_runner）。修改模型后需重新生成：

```bash
dart run build_runner build
```
