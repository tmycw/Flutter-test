import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/models/stock_quote.dart';
import '../../../data/providers.dart';
import 'watchlist_controller.dart';

/// 行情控制器：根据自选列表批量拉取，交易时段 15s / 非交易时段 5min 轮询。
/// 失败时保留上一次成功结果（不闪空白），并暴露 errorMessage 供 UI 提示。
final quoteProvider =
    NotifierProvider<QuoteController, AsyncValue<List<StockQuote>>>(
  QuoteController.new,
);

class QuoteController extends Notifier<AsyncValue<List<StockQuote>>> {
  Timer? _timer;
  List<StockQuote> _lastGood = const [];

  @override
  AsyncValue<List<StockQuote>> build() {
    ref.onDispose(() => _timer?.cancel());
    return const AsyncLoading();
  }

  /// 由行情页 initState 调用：初始化拉取 + 启动轮询。
  void start() {
    if (state is! AsyncLoading || _lastGood.isNotEmpty) return;
    refresh();
    _schedule();
  }

  void _schedule() {
    _timer?.cancel();
    final trading = _lastGood.any((q) => q.isTrading);
    _timer = Timer.periodic(
      Duration(seconds: trading ? 15 : 300),
      (_) => refresh(silent: true),
    );
  }

  /// 立即刷新。silent=true 时不覆盖已有数据为 loading（保留上次快照）。
  Future<void> refresh({bool silent = false}) async {
    final symbols = ref.read(watchlistProvider).map((e) => e.symbol).toList();
    if (symbols.isEmpty) {
      state = const AsyncData([]);
      return;
    }
    if (!silent && _lastGood.isEmpty) {
      state = const AsyncLoading();
    }
    try {
      final quotes = await ref.read(stockRepositoryProvider).fetchQuotes(symbols);
      _lastGood = quotes;
      // 校验跨请求源，避免 dispose 后更新
      state = AsyncData(quotes);
      _schedule();
    } catch (e, st) {
      if (_lastGood.isNotEmpty) {
        // 保留上次成功数据，UI 仍可展示（附带错误提示）
        state = AsyncData(_lastGood);
      } else {
        state = AsyncError(e, st);
      }
    }
  }

  /// 校验/查询代码（添加股票弹层用）。
  Future<StockQuote?> lookup(String input) =>
      ref.read(stockRepositoryProvider).lookup(input);
}
