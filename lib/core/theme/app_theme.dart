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
      extensions: const [
        MarketColors(
          positive: Color(0xFFD32F2F), // A 股惯例：涨=红
          negative: Color(0xFF2E9E5B), // 跌=绿
          flat: Color(0xFF757575),
        ),
      ],
    );
  }
}

/// 行情涨跌色（A 股惯例：红涨绿跌），以 ThemeExtension 注入，随主题切换。
@immutable
class MarketColors extends ThemeExtension<MarketColors> {
  const MarketColors({
    required this.positive,
    required this.negative,
    required this.flat,
  });

  final Color positive;
  final Color negative;
  final Color flat;

  Color of(double? value) =>
      value == null ? flat : value > 0 ? positive : value < 0 ? negative : flat;

  @override
  MarketColors copyWith({Color? positive, Color? negative, Color? flat}) =>
      MarketColors(
        positive: positive ?? this.positive,
        negative: negative ?? this.negative,
        flat: flat ?? this.flat,
      );

  @override
  MarketColors lerp(ThemeExtension<MarketColors>? other, double t) {
    if (other is! MarketColors) return this;
    return MarketColors(
      positive: Color.lerp(positive, other.positive, t)!,
      negative: Color.lerp(negative, other.negative, t)!,
      flat: Color.lerp(flat, other.flat, t)!,
    );
  }
}
