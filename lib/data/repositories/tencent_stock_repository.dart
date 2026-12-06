import 'dart:typed_data';

import 'package:dio/dio.dart';

import '../../core/encoding/gbk_decoder.dart';
import '../models/stock_quote.dart';
import 'stock_repository.dart';
import 'stock_symbols.dart';

/// 腾讯财经行情（主数据源）。
/// 端点：https://qt.gtimg.cn/q=sz000625,sh600519
/// 返回 GBK 文本，字段以 ~ 分隔（见 STOCK_FEATURE_DESIGN.md 的字段映射表）。
class TencentStockRepository implements StockRepository {
  TencentStockRepository({Dio? dio})
      : _dio = dio ??
            Dio(BaseOptions(
              connectTimeout: const Duration(seconds: 10),
              receiveTimeout: const Duration(seconds: 10),
              headers: const {'User-Agent': 'Mozilla/5.0'},
            ));

  final Dio _dio;
  static const _endpoint = 'https://qt.gtimg.cn/q=';

  @override
  Future<List<StockQuote>> fetchQuotes(List<String> symbols) async {
    if (symbols.isEmpty) return const [];
    final normalized = symbols.map(StockSymbols.normalize).toList();
    final response = await _dio.get<List<int>>(
      '$_endpoint${normalized.join(',')}',
      options: Options(responseType: ResponseType.bytes),
    );
    final data = response.data;
    if (data == null || data.isEmpty) {
      throw Exception('腾讯行情返回空数据');
    }
    final text = await decodeGbk(Uint8List.fromList(data));
    return parseQuotes(text, normalized);
  }

  /// 解析腾讯返回文本（static 便于单测，不依赖网络）。
  static List<StockQuote> parseQuotes(String text, List<String> requested) {
    final parsed = <String, StockQuote>{};
    final regex = RegExp(r'v_([a-z]{2}\d{6})="([^"]*)"');
    for (final match in regex.allMatches(text)) {
      final symbol = match.group(1)!;
      final fields = match.group(2)!.split('~');
      if (fields.length < 35) continue;
      parsed[symbol] = _toQuote(symbol, fields);
    }
    // 保持入参顺序，缺失项用占位（name='--'）
    return requested
        .map((s) => parsed[s] ?? _placeholder(s))
        .toList(growable: false);
  }

  static StockQuote _toQuote(String symbol, List<String> f) {
    final quotedAt = _parseTimestamp(f[30]);
    return StockQuote(
      symbol: symbol,
      code: f[2],
      name: f[1].isEmpty ? '--' : f[1],
      market: StockSymbols.market(symbol),
      price: _num(f[3]),
      previousClose: _num(f[4]),
      open: _num(f[5]),
      high: _num(f[33]),
      low: _num(f[34]),
      change: _num(f[31]),
      changePercent: _num(f[32]),
      volume: _int(f[6]),
      turnover: _num(f[37]),
      turnoverRate: _num(f[38]),
      peRatio: _num(f[39]),
      marketCap: _num(f[45]),
      quotedAt: quotedAt,
      isTrading: _isTrading(quotedAt),
      isSuspended: _num(f[6]) == 0 && _num(f[3]) == 0,
    );
  }

  static double? _num(String? s) =>
      (s == null || s.isEmpty) ? null : double.tryParse(s);

  static int? _int(String? s) =>
      (s == null || s.isEmpty) ? null : int.tryParse(s);

  /// 腾讯时间串：20261204161430
  static DateTime _parseTimestamp(String s) {
    if (s.length < 14) return DateTime.now();
    try {
      return DateTime(
        int.parse(s.substring(0, 4)),
        int.parse(s.substring(4, 6)),
        int.parse(s.substring(6, 8)),
        int.parse(s.substring(8, 10)),
        int.parse(s.substring(10, 12)),
        int.parse(s.substring(12, 14)),
      );
    } catch (_) {
      return DateTime.now();
    }
  }

  /// 行情时间落在今天且指针位于交易时段，才算「交易中」。
  static bool _isTrading(DateTime quotedAt) {
    final now = DateTime.now();
    final sameDay = quotedAt.year == now.year &&
        quotedAt.month == now.month &&
        quotedAt.day == now.day;
    if (!sameDay || now.weekday > 5) return false;
    final m = now.hour * 60 + now.minute;
    return (m >= 570 && m <= 690) || (m >= 780 && m <= 900);
  }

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
