/// 股票代码规范化工具（UI 输入 → 数据层统一符号）。
class StockSymbols {
  const StockSymbols._();

  /// 支持：000625 / sz000625 / SH600519 / 600519
  static String normalize(String raw) {
    final input = raw.trim().toLowerCase();
    if (input.isEmpty) return '';
    final standard = RegExp(r'^(sz|sh|bj|hk)(\d{5})$').firstMatch(input);
    if (standard != null) return input;

    final digits = RegExp(r'\d+').firstMatch(input)?.group(0);
    if (digits == null || digits.length < 4) return '';
    final code = digits.length > 6 ? digits.substring(0, 6) : digits.padLeft(6, '0');
    return '${prefixFor(code)}$code';
  }

  /// 按 A 股代码段推断市场前缀。
  static String prefixFor(String code) {
    if (code.startsWith('6') || code.startsWith('5') || code.startsWith('1')) return 'sh';
    if (code.startsWith('8') || code.startsWith('4')) return 'bj';
    return 'sz';
  }

  static String market(String symbol) => symbol.length >= 2 ? symbol.substring(0, 2) : '';

  static String code(String symbol) => symbol.length > 2 ? symbol.substring(2) : symbol;

  /// 东方财富 secid：沪市=1，深市/北交所=0。
  static String eastmoneySecid(String symbol) {
    final m = market(symbol);
    final id = m == 'sh' ? '1' : '0';
    return '$id.${code(symbol)}';
  }
}
