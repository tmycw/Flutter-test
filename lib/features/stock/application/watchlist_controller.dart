import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/constants.dart';
import '../../../data/models/watchlist_item.dart';

/// 自选股列表控制器：增删改 + 本地持久化（只存符号与顺序，不存行情）。
final watchlistProvider =
    NotifierProvider<WatchlistController, List<WatchlistItem>>(
  WatchlistController.new,
);

class WatchlistController extends Notifier<List<WatchlistItem>> {
  @override
  List<WatchlistItem> build() => const [
        WatchlistItem(
          symbol: AppConstants.defaultStockSymbol,
          alias: AppConstants.defaultStockName,
          sortOrder: 0,
        ),
      ];

  /// 应用启动时读取持久化列表；无记录则写入默认标的（长安汽车）。
  Future<void> initialize() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(AppConstants.prefWatchlist);
    if (saved == null || saved.isEmpty) {
      await prefs.setStringList(AppConstants.prefWatchlist, [
        AppConstants.defaultStockSymbol,
      ]);
      state = [
        const WatchlistItem(
          symbol: AppConstants.defaultStockSymbol,
          alias: AppConstants.defaultStockName,
          sortOrder: 0,
        ),
      ];
      return;
    }
    state = [
      for (var i = 0; i < saved.length; i++)
        WatchlistItem(symbol: saved[i], alias: '', sortOrder: i),
    ];
  }

  Future<void> add(String symbol, {String alias = ''}) async {
    final normalized = symbol.trim().toLowerCase();
    if (state.any((item) => item.symbol == normalized)) return;
    final next = [
      ...state,
      WatchlistItem(symbol: normalized, alias: alias, sortOrder: state.length),
    ];
    await _persist(next);
    state = next;
  }

  Future<void> remove(String symbol) async {
    final next = <WatchlistItem>[];
    for (final item in state) {
      if (item.symbol == symbol) continue;
      next.add(item.copyWith(sortOrder: next.length));
    }
    await _persist(next);
    state = next;
  }

  Future<void> _persist(List<WatchlistItem> items) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      AppConstants.prefWatchlist,
      items.map((e) => e.symbol).toList(),
    );
  }
}
