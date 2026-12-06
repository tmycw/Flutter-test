import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_theme.dart';
import '../../../data/models/stock_quote.dart';
import '../../../data/repositories/stock_symbols.dart';
import '../application/quote_controller.dart';
import '../application/watchlist_controller.dart';

/// 添加股票底部弹层：输入代码 → 防抖查询 → 展示识别结果 → 确认添加。
class AddStockSheet extends ConsumerStatefulWidget {
  const AddStockSheet({super.key});

  @override
  ConsumerState<AddStockSheet> createState() => _AddStockSheetState();
}

class _AddStockSheetState extends ConsumerState<AddStockSheet> {
  final _controller = TextEditingController();
  Timer? _debounce;
  StockQuote? _candidate;
  String? _message;
  bool _searching = false;

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    _debounce?.cancel();
    setState(() {
      _candidate = null;
      _message = null;
      _searching = false;
    });
    final normalized = StockSymbols.normalize(value);
    if (normalized.isEmpty) return;
    _debounce = Timer(const Duration(milliseconds: 400), () async {
      setState(() => _searching = true);
      final quote = await ref.read(quoteProvider.notifier).lookup(value);
      if (!mounted) return;
      setState(() {
        _searching = false;
        _candidate = quote;
        _message = quote == null ? '未找到该股票，请检查代码' : null;
      });
    });
  }

  Future<void> _confirm() async {
    final quote = _candidate;
    if (quote == null) return;
    final exists = ref
        .read(watchlistProvider)
        .any((item) => item.symbol == quote.symbol);
    if (exists) {
      setState(() => _message = '该股票已在自选中');
      return;
    }
    await ref
        .read(watchlistProvider.notifier)
        .add(quote.symbol, alias: quote.name);
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final colors = Theme.of(context).extension<MarketColors>()!;

    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Icon(Icons.add_chart),
              const SizedBox(width: 10),
              const Text('添加股票', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const Spacer(),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _controller,
            onChanged: _onChanged,
            keyboardType: TextInputType.number,
            autofocus: true,
            decoration: const InputDecoration(
              hintText: '输入股票代码，如 600519',
              prefixIcon: Icon(Icons.search),
            ),
          ),
          const SizedBox(height: 16),
          if (_searching)
            const Center(child: CircularProgressIndicator())
          else if (_candidate != null)
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: cs.surfaceContainerHighest.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${_candidate!.name}  ${_candidate!.code}',
                          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '现价 ¥${_candidate!.price?.toStringAsFixed(2) ?? '--'}',
                          style: TextStyle(
                            fontSize: 13,
                            color: colors.of(_candidate!.changePercent),
                          ),
                        ),
                      ],
                    ),
                  ),
                  FilledButton(
                    onPressed: _confirm,
                    child: const Text('确认添加'),
                  ),
                ],
              ),
            )
          else if (_message != null)
            Text(
              _message!,
              style: TextStyle(fontSize: 13, color: colors.negative),
            )
          else
            Text(
              '支持 A 股代码（6 位数字），输入后自动识别',
              style: TextStyle(fontSize: 12, color: cs.onSurface.withValues(alpha: 0.5)),
            ),
        ],
      ),
    );
  }
}
