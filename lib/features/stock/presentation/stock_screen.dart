import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/ui/section_header.dart';
import '../application/quote_controller.dart';
import '../application/watchlist_controller.dart';
import 'add_stock_sheet.dart';
import 'stock_card.dart';

/// 行情页（View 层：观察 quote/watchlist provider，转发事件，无业务逻辑）。
class StockScreen extends ConsumerStatefulWidget {
  const StockScreen({super.key});

  @override
  ConsumerState<StockScreen> createState() => _StockScreenState();
}

class _StockScreenState extends ConsumerState<StockScreen> {
  @override
  void initState() {
    super.initState();
    // 首帧后启动拉取 + 轮询（避免在 build 中触发状态更新）
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(watchlistProvider.notifier).initialize().then((_) {
        if (mounted) ref.read(quoteProvider.notifier).start();
      });
    });
  }

  Future<void> _addStock() async {
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => const AddStockSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final quoteState = ref.watch(quoteProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('行情'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: '刷新行情',
            onPressed: () => ref.read(quoteProvider.notifier).refresh(),
          ),
        ],
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () => ref.read(quoteProvider.notifier).refresh(),
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Expanded(
                      child: SectionHeader(
                        title: '我的自选',
                        subtitle: '默认展示长安汽车，可自行添加',
                      ),
                    ),
                    OutlinedButton.icon(
                      onPressed: _addStock,
                      icon: const Icon(Icons.add, size: 18),
                      label: const Text('添加'),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                switch (quoteState) {
                  AsyncLoading() => const _LoadingState(),
                  AsyncError() => _ErrorState(
                      onRetry: () => ref.read(quoteProvider.notifier).refresh(),
                    ),
                  AsyncData(:final value) => value.isEmpty
                      ? _EmptyState(onAdd: _addStock)
                      : Column(
                          children: [
                            for (final quote in value)
                              Padding(
                                padding: const EdgeInsets.only(bottom: 14),
                                child: StockCard(
                                  quote: quote,
                                  onRemove: () async {
                                    final messenger = ScaffoldMessenger.of(context);
                                    await ref
                                        .read(watchlistProvider.notifier)
                                        .remove(quote.symbol);
                                    if (!mounted) return;
                                    messenger.showSnackBar(
                                      SnackBar(content: Text('已移除 ${quote.name}')),
                                    );
                                    ref.read(quoteProvider.notifier).refresh();
                                  },
                                ),
                              ),
                          ],
                        ),
                },
                const SizedBox(height: 8),
                Text(
                  '数据来自公开行情接口，仅供参考，不构成投资建议。',
                  style: TextStyle(
                    fontSize: 11,
                    color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.45),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LoadingState extends StatelessWidget {
  const _LoadingState();

  @override
  Widget build(BuildContext context) => const Padding(
        padding: EdgeInsets.symmetric(vertical: 80),
        child: Center(child: CircularProgressIndicator()),
      );
}

class _ErrorState extends StatelessWidget {
  const _ErrorState({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 60),
        child: Column(
          children: [
            const Icon(Icons.wifi_off, size: 40),
            const SizedBox(height: 12),
            const Text('行情获取失败，请检查网络'),
            const SizedBox(height: 12),
            FilledButton(onPressed: onRetry, child: const Text('重试')),
          ],
        ),
      );
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.onAdd});

  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 60),
        child: Column(
          children: [
            const Icon(Icons.bookmark_border, size: 40),
            const SizedBox(height: 12),
            const Text('还没有自选股'),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: onAdd,
              icon: const Icon(Icons.add),
              label: const Text('添加第一只股票'),
            ),
          ],
        ),
      );
}
