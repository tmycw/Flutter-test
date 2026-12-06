import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/constants.dart';
import '../core/theme/app_theme.dart';
import '../core/theme/theme_controller.dart';
import 'router.dart';

/// 应用根组件（ConsumerWidget：可观察 themeModeProvider）
class DemoApp extends ConsumerStatefulWidget {
  const DemoApp({super.key});

  @override
  ConsumerState<DemoApp> createState() => _DemoAppState();
}

class _DemoAppState extends ConsumerState<DemoApp> {
  @override
  void initState() {
    super.initState();
    // 主题初始化：Web 端读取 ?theme= 参数（与截图脚本兼容），否则用持久化偏好
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(themeModeProvider.notifier).initialize(
            urlTheme: _urlTheme(),
          );
    });
  }

  String? _urlTheme() {
    // 通过 Uri.base 读取（main.dart 已按平台处理）
    return Uri.base.queryParameters[AppConstants.queryTheme];
  }

  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeModeProvider);
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: themeMode,
      routerConfig: router,
    );
  }
}
