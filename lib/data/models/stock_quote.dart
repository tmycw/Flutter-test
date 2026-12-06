import 'package:freezed_annotation/freezed_annotation.dart';

part 'stock_quote.freezed.dart';

/// 股票行情快照（不可变）。
/// 注意：行情是瞬时数据，不持久化；只持久化自选列表符号。
@freezed
abstract class StockQuote with _$StockQuote {
  const factory StockQuote({
    required String symbol, // 规范键：sz000625 / sh600519
    required String code, // 000625
    required String name, // 长安汽车
    required String market, // sz / sh / hk
    double? price,
    double? previousClose,
    double? open,
    double? high,
    double? low,
    double? change,
    double? changePercent,
    int? volume, // 手
    double? turnover, // 万元
    double? turnoverRate, // %
    double? peRatio,
    double? marketCap, // 亿元
    required DateTime quotedAt, // 行情时间（可能来自上一交易日）
    required bool isTrading, // 是否处于交易时段
    @Default(false) bool isSuspended, // 停牌
  }) = _StockQuote;
}
