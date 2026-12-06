import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/models/discover_item.dart';
import '../../../data/providers.dart';

/// 发现页状态（不可变，UI 层只观察与转发事件）
class DiscoverState {
  const DiscoverState({
    this.query = '',
    this.category = '全部',
    this.allItems = const [],
    this.categories = const [],
  });

  final String query;
  final String category;
  final List<DiscoverItem> allItems;
  final List<String> categories;

  /// 计算结果：按分类 + 关键词过滤（业务逻辑在 Controller，不在 widget 里）
  List<DiscoverItem> get filtered {
    final q = query.toLowerCase();
    return allItems.where((item) {
      final matchCategory = category == '全部' || item.tag == category;
      final matchQuery = q.isEmpty ||
          item.title.toLowerCase().contains(q) ||
          item.description.toLowerCase().contains(q) ||
          item.tag.toLowerCase().contains(q);
      return matchCategory && matchQuery;
    }).toList(growable: false);
  }
}

/// 发现页 ViewModel（NotifierProvider）：管理搜索与筛选状态
final discoverControllerProvider =
    NotifierProvider<DiscoverController, DiscoverState>(DiscoverController.new);

class DiscoverController extends Notifier<DiscoverState> {
  @override
  DiscoverState build() {
    final repo = ref.read(contentRepositoryProvider);
    return DiscoverState(
      allItems: repo.getDiscoverItems(),
      categories: repo.getDiscoverCategories(),
    );
  }

  void setQuery(String query) =>
      state = DiscoverState(
        query: query,
        category: state.category,
        allItems: state.allItems,
        categories: state.categories,
      );

  void setCategory(String category) =>
      state = DiscoverState(
        query: state.query,
        category: category,
        allItems: state.allItems,
        categories: state.categories,
      );

  void clearQuery() => setQuery('');
}
