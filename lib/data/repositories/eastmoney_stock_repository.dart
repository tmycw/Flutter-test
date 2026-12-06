import 'package:dio/dio.dart';

import '../models/stock_quote.dart';
import 'stock_repository.dart';
import 'stock_symbols.dart';

/// 东方财富行情（备用数据源，JSON/UTF-8，可插拔替换）。
/// 本网络环境下 502，但用户手机国内网络通常可达；失败时由 fallback 切腾讯。
class EastmoneyStockRepository implements StockRepository {
  EastmoneyStockRepository({Dio? dio})
      : _dio = dio ??
            Dio(BaseOptions(
              connectTimeout: const Duration(seconds: 8),
              receiveTimeout: const Duration(seconds: 8),
              headers: const {
                'User-Agent': 'Mozilla/5.0',
                'Referer': 'https://quote.eastmoney.com/',
              },
            ));

  final Dio _dio;
  static const _endpoint = 'https://push2.eastmoney.com/api/qt/ulist.np/get';
  static const _fields = 'f2,f3,f4,f12,f14,f15,f16,f17,f18';
  static const _ut = 'fa5fd1943c7b386f172d6893dbbd1d0c';

  @override
  Future<List<StockQuote>> fetchQuotes(List<String> symbols) async {
    if (symbols.isEmpty) return const [];
    final normalized = symbols.map(StockSymbols.normalize).toList();
    final secids = normalized.map(StockSymbols.eastmoneySecid).join(',');
    final response = await _dio.get<Map<String, dynamic>>(
      _endpoint,
      queryParameters: {
        'secids': secids,
        'fields': _fields,
        'ut': _ut,
        'fltt': '2',
        'invt': '2',
      },
    );
    final diff = response.data?['data']?['diff'] as List<dynamic>? ?? [];
    final parsed = <String, StockQuote>{};
    for (final raw in diff) {
      if (raw is! Map) continue;
      final code = raw['f12']?.toString() ?? '';
      final symbol = '${StockSymbols.prefixFor(code)}$code';
      parsed[symbol] = StockQuote(
        symbol: symbol,
        code: code,
        name: raw['f14']?.toString() ?? '--',
        market: StockSymbols.market(symbol),
        price: _num(raw['f2']),
        changePercent: _num(raw['f3']),
        change: _num(raw['f4']),
        high: _num(raw['f15']),
        low: _num(raw['f16']),
        open: _num(raw['f17']),
        previousClose: _num(raw['f18']),
        quotedAt: DateTime.now(),
        isTrading: true,
      );
    }
    return normalized
        .map((s) => parsed[s] ?? _placeholder(s))
        .toList(growable: false);
  }

  static double? _num(dynamic v) =>
      v == null || v == '-' ? null : double.tryParse(v.toString());

  static StockQuote _placeholder(String symbol) => StockQuote(
        symbol: symbol,
        code: StockSymbols.code(symbol),
        name: '--',
        market: StockSymbols.market(symbol),
        quotedAt: DateTime.now(),
        isTrading: false,
      );

  @override
  Future<StockQuote?> lookup(String input) async {
    final symbol = StockSymbols.normalize(input);
    if (symbol.isEmpty) return null;
    final list = await fetchQuotes([symbol]);
    if (list.isEmpty) return null;
    final q = list.first;
    return (q.name == '--' || q.price == null) ? null : q;
  }
}
