import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_demo_app/app/app.dart';
import 'package:flutter_demo_app/data/providers.dart';
import 'package:flutter_demo_app/features/discover/application/discover_controller.dart';

void main() {
  testWidgets('应用启动冒烟测试', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: DemoApp()));
    await tester.pumpAndSettle();

    // 首页标题出现在 AppBar 与 Hero 卡片
    expect(find.text('Flutter 实验室'), findsWidgets);
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(Scaffold), findsWidgets);
  });

  test('发现页 Controller 搜索过滤逻辑', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    final controller = container.read(discoverControllerProvider.notifier);
    final all = container.read(discoverControllerProvider).allItems;
    expect(all.length, greaterThan(0));

    // 关键词过滤（大小写不敏感）
    controller.setQuery('material');
    final results = container.read(discoverControllerProvider).filtered;
    expect(results, isNotEmpty);
    expect(
      results.every(
        (item) =>
            item.title.toLowerCase().contains('material') ||
            item.description.toLowerCase().contains('material') ||
            item.tag.toLowerCase().contains('material'),
      ),
      isTrue,
    );

    // 清空搜索
    controller.clearQuery();
    expect(container.read(discoverControllerProvider).filtered.length, all.length);

    // 分类过滤
    controller.setCategory('设计');
    final designResults = container.read(discoverControllerProvider).filtered;
    expect(designResults, isNotEmpty);
    expect(designResults.every((item) => item.tag == '设计'), isTrue);
  });

  test('Repository 提供稳定的数据源', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    final repo = container.read(contentRepositoryProvider);
    expect(repo.getFeatures(), hasLength(4));
    expect(repo.getDiscoverItems(), hasLength(6));
    expect(repo.getActivities(), hasLength(3));
    expect(repo.getDiscoverCategories(), contains('全部'));
  });
}
