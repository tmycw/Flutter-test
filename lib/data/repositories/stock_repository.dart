import '../models/stock_quote.dart';

/// 行情数据源抽象（依赖倒置：上层只依赖此接口）。
abstract class StockRepository {
  /// 批量拉取；返回顺序与入参一致，失败项 name='--' 作占位。
  Future<List<StockQuote>> fetchQuotes(List<String> symbols);

  /// 校验代码并返回规范化行情；无效返回 null。
  Future<StockQuote?> lookup(String input);
}
