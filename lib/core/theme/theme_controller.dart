import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../constants.dart';

/// 主题模式控制器：状态管理与业务逻辑从 widget 中抽离（MVVM 的 ViewModel）。
///
/// - 状态存在 Riverpod 的 NotifierProvider 中，widget 通过 ref.watch 观察
/// - 偏好用 shared_preferences 持久化，重启后保持（修复原项目主题重启丢失的问题）
final themeModeProvider =
    NotifierProvider<ThemeModeController, ThemeMode>(ThemeModeController.new);

class ThemeModeController extends Notifier<ThemeMode> {
  @override
  ThemeMode build() => ThemeMode.system;

  /// 应用启动时读取持久化偏好。Web 端若 URL 带 theme 参数，则以参数为优先
  /// （保持截图脚本 ?theme=dark 的行为）。
  Future<void> initialize({String? urlTheme}) async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(AppConstants.prefThemeMode);
    state = _resolve(urlTheme: urlTheme, saved: saved);
  }

  /// 切换主题并持久化
  Future<void> setThemeMode(ThemeMode mode) async {
    state = mode;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(AppConstants.prefThemeMode, mode.name);
  }

  /// 重置为跟随系统
  Future<void> reset() => setThemeMode(ThemeMode.system);

  ThemeMode _resolve({String? urlTheme, String? saved}) {
    // URL 参数优先级最高（仅 Web 截图/展示使用）
    switch (urlTheme) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      case 'system':
        return ThemeMode.system;
    }
    // 其次用持久化的值
    switch (saved) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      case 'system':
        return ThemeMode.system;
    }
    return ThemeMode.system;
  }
}

/// ThemeMode 的展示文案扩展（放在 core，供各页面复用）
extension ThemeModeLabel on ThemeMode {
  String get label => switch (this) {
        ThemeMode.light => '浅色',
        ThemeMode.dark => '深色',
        ThemeMode.system => '跟随系统',
      };
}
