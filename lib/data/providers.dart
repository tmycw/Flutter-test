import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'repositories/content_repository.dart';
import 'repositories/eastmoney_stock_repository.dart';
import 'repositories/fallback_stock_repository.dart';
import 'repositories/in_memory_content_repository.dart';
import 'repositories/mock_stock_repository.dart';
import 'repositories/stock_repository.dart';
import 'repositories/tencent_stock_repository.dart';

/// 依赖注入点：UI 层通过 ref.watch 获取仓库，不直接 new 具体实现。
final contentRepositoryProvider = Provider<ContentRepository>((ref) {
  return const InMemoryContentRepository();
});

/// 行情仓库：主腾讯 + 备东方财富；Web 端用 Mock（截图/测试无网络依赖）。
/// 真机上走真实源自动降级，未来换源只改这一处。
final stockRepositoryProvider = Provider<StockRepository>((ref) {
  if (kIsWeb) {
    return const MockStockRepository();
  }
  return FallbackStockRepository([
    TencentStockRepository(),
    EastmoneyStockRepository(),
  ]);
});
