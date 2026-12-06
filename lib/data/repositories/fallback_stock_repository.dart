import '../models/stock_quote.dart';
import 'stock_repository.dart';

/// 组合数据源：主源失败自动切备用，全部失败抛最后一个异常。
class FallbackStockRepository implements StockRepository {
  const FallbackStockRepository(this._sources);

  final List<StockRepository> _sources;

  @override
  Future<List<StockQuote>> fetchQuotes(List<String> symbols) async {
    Object? lastError;
    for (final source in _sources) {
      try {
        final result = await source.fetchQuotes(symbols);
        // 只要有一只有效就认为该源可用
        if (result.any((q) => q.name != '--' && q.price != null)) {
          return result;
        }
      } catch (e) {
        lastError = e;
      }
    }
    throw lastError ?? Exception('所有行情数据源均不可用');
  }

  @override
  Future<StockQuote?> lookup(String input) async {
    for (final source in _sources) {
      try {
        final quote = await source.lookup(input);
        if (quote != null) return quote;
      } catch (_) {
        // 换下一个源
      }
    }
    return null;
  }
}
