import 'package:flutter/material.dart';

/// 应用主题配置（设计令牌集中管理）
///
/// 遵循 Material 3 最佳实践：通过 ColorScheme.fromSeed 生成整套配色，
/// 页面组件只引用 Theme.of(context).colorScheme，不硬编码颜色。
class AppTheme {
  const AppTheme._();

  static const Color primarySeed = Color(0xFF6750A4);
  static const Color accent = Color(0xFF00BFA5);

  /// 卡片/入口的统一圆角
  static const double cardRadius = 16;
  static const double heroRadius = 24;

  static ThemeData light() => _build(Brightness.light, const Color(0xFFF7F7FB));
  static ThemeData dark() => _build(Brightness.dark, const Color(0xFF121216));

  static ThemeData _build(Brightness brightness, Color scaffoldBackground) {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primarySeed,
        brightness: brightness,
      ),
      scaffoldBackgroundColor: scaffoldBackground,
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 1,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(cardRadius),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
