/// 应用级常量（集中管理，避免魔法字符串散落在代码中）
class AppConstants {
  const AppConstants._();

  static const String appName = 'Flutter 实验室';
  static const String version = '1.0.0 (1)';

  /// Web 端截图/展示用的查询参数键（保持与 scripts/capture_screenshots.py 兼容）
  static const String queryPage = 'page';
  static const String queryTheme = 'theme';

  /// 路由路径
  static const String routeHome = '/';
  static const String routeComponents = '/components';
  static const String routeDiscover = '/discover';
  static const String routeStock = '/stock';
  static const String routeProfile = '/profile';

  /// 本地存储键
  static const String prefThemeMode = 'theme_mode';
  static const String prefWatchlist = 'stock_watchlist';

  /// 股票行情：默认标的（A 股 长安汽车）
  static const String defaultStockSymbol = 'sz000625';
  static const String defaultStockName = '长安汽车';
  static const String defaultStockCode = '000625';
}
