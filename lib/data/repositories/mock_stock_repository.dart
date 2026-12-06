import '../models/stock_quote.dart';
import 'stock_repository.dart';
import 'stock_symbols.dart';

/// Mock 数据源：Web 无网络 / 测试时用，数据取自 2026-12-04 实测快照。
class MockStockRepository implements StockRepository {
  const MockStockRepository();

  static final Map<String, StockQuote> _snapshot = {
    'sz000625': StockQuote(
      symbol: 'sz000625',
      code: '000625',
      name: '长安汽车',
      market: 'sz',
      price: 6.29,
      previousClose: 6.39,
      open: 6.39,
      high: 6.40,
      low: 6.26,
      change: -0.10,
      changePercent: -1.56,
      volume: 447739,
      turnover: 28251,
      turnoverRate: 0.54,
      peRatio: 57.77,
      marketCap: 623.52,
      quotedAt: DateTime(2026, 12, 4, 16, 14, 30),
      isTrading: false,
    ),
    'sh600519': StockQuote(
      symbol: 'sh600519',
      code: '600519',
      name: '贵州茅台',
      market: 'sh',
      price: 1421.00,
      previousClose: 1430.50,
      open: 1428.00,
      high: 1435.00,
      low: 1418.00,
      change: -9.50,
      changePercent: -0.66,
      volume: 31245,
      turnover: 444120,
      turnoverRate: 0.25,
      peRatio: 22.31,
      marketCap: 17853.00,
      quotedAt: DateTime(2026, 12, 4, 15, 0, 0),
      isTrading: false,
    ),
  };

  @override
  Future<List<StockQuote>> fetchQuotes(List<String> symbols) async {
    return symbols
        .map(StockSymbols.normalize)
        .map((s) => _snapshot[s] ?? _unknown(s))
        .toList(growable: false);
  }

  @override
  Future<StockQuote?> lookup(String input) async {
    final symbol = StockSymbols.normalize(input);
    return _snapshot[symbol];
  }

  static StockQuote _unknown(String symbol) => StockQuote(
        symbol: symbol,
        code: StockSymbols.code(symbol),
        name: '--',
        market: StockSymbols.market(symbol),
        quotedAt: DateTime.now(),
        isTrading: false,
      );
}
