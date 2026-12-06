import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../data/models/stock_quote.dart';

/// 单只股票行情卡片（展示层：只负责渲染传入的 quote）。
class StockCard extends StatelessWidget {
  const StockCard({
    super.key,
    required this.quote,
    required this.onRemove,
  });

  final StockQuote quote;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<MarketColors>()!;
    final changeColor = colors.of(quote.changePercent);
    final cs = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        quote.name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${quote.code} · ${quote.market.toUpperCase()}',
                        style: TextStyle(
                          fontSize: 11,
                          color: cs.onSurface.withValues(alpha: 0.55),
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.delete_outline, size: 20),
                  tooltip: '移除自选',
                  onPressed: onRemove,
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  _price,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                    fontFeatures: [FontFeature.tabularFigures()],
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  '$_change  $_changePercent',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: changeColor,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Divider(height: 1, color: cs.outline.withValues(alpha: 0.5)),
            const SizedBox(height: 12),
            _MetricsGrid(quote: quote),
            const SizedBox(height: 10),
            Row(
              children: [
                Icon(
                  quote.isTrading ? Icons.circle : Icons.history,
                  size: 11,
                  color: quote.isTrading ? colors.positive : cs.onSurface.withValues(alpha: 0.5),
                ),
                const SizedBox(width: 5),
                Text(
                  '${quote.isTrading ? '交易中' : '已收盘'} · ${_formatTime(quote.quotedAt)}',
                  style: TextStyle(
                    fontSize: 11,
                    color: cs.onSurface.withValues(alpha: 0.55),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String get _price => quote.price == null
      ? '--'
      : quote.price!.toStringAsFixed(2);

  String get _change => quote.change == null
      ? '--'
      : '${quote.change! > 0 ? '+' : ''}${quote.change!.toStringAsFixed(2)}';

  String get _changePercent => quote.changePercent == null
      ? '--'
      : '${quote.changePercent! > 0 ? '+' : ''}${quote.changePercent!.toStringAsFixed(2)}%';

  static String _formatTime(DateTime t) {
    final m = t.month.toString().padLeft(2, '0');
    final d = t.day.toString().padLeft(2, '0');
    final h = t.hour.toString().padLeft(2, '0');
    final min = t.minute.toString().padLeft(2, '0');
    return '$m-$d $h:$min';
  }
}

class _MetricsGrid extends StatelessWidget {
  const _MetricsGrid({required this.quote});

  final StockQuote quote;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final labelStyle = TextStyle(
      fontSize: 11,
      color: cs.onSurface.withValues(alpha: 0.55),
    );
    final valueStyle = const TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w600,
      fontFeatures: [FontFeature.tabularFigures()],
    );
    String fmt(double? v) => v == null ? '--' : v.toStringAsFixed(2);

    return Wrap(
      spacing: 24,
      runSpacing: 12,
      children: [
        _Metric(label: '今开', value: fmt(quote.open), labelStyle: labelStyle, valueStyle: valueStyle),
        _Metric(label: '最高', value: fmt(quote.high), labelStyle: labelStyle, valueStyle: valueStyle),
        _Metric(label: '昨收', value: fmt(quote.previousClose), labelStyle: labelStyle, valueStyle: valueStyle),
        _Metric(label: '最低', value: fmt(quote.low), labelStyle: labelStyle, valueStyle: valueStyle),
        _Metric(label: '成交额', value: _turnover, labelStyle: labelStyle, valueStyle: valueStyle),
        _Metric(label: '换手', value: fmt(quote.turnoverRate), labelStyle: labelStyle, valueStyle: valueStyle),
      ],
    );
  }

  String get _turnover {
    if (quote.turnover == null) return '--';
    return quote.turnover! >= 10000
        ? '${(quote.turnover! / 10000).toStringAsFixed(2)}亿'
        : '${quote.turnover!.toStringAsFixed(0)}万';
  }
}

class _Metric extends StatelessWidget {
  const _Metric({
    required this.label,
    required this.value,
    required this.labelStyle,
    required this.valueStyle,
  });

  final String label;
  final String value;
  final TextStyle labelStyle;
  final TextStyle valueStyle;

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: labelStyle),
          const SizedBox(height: 3),
          Text(value, style: valueStyle),
        ],
      );
}
