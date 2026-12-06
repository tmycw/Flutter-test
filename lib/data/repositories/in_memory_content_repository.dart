import 'package:flutter/material.dart';

import '../models/activity_item.dart';
import '../models/discover_item.dart';
import '../models/feature_item.dart';
import 'content_repository.dart';

/// 内存静态数据源实现（当前 Demo 无后端；未来可替换为 RemoteContentRepository）
class InMemoryContentRepository implements ContentRepository {
  const InMemoryContentRepository();

  static const _seed = Color(0xFF6750A4);
  static const _blue = Color(0xFF4A90E2);
  static const _red = Color(0xFFFF6B6B);
  static const _green = Color(0xFF00BFA5);
  static const _orange = Color(0xFFFFA726);
  static const _pink = Color(0xFFEC407A);

  @override
  List<FeatureItem> getFeatures() => const [
        FeatureItem(
          title: '组件库',
          subtitle: '40+ 常用组件',
          icon: Icons.widgets_outlined,
          color: _seed,
        ),
        FeatureItem(
          title: '动画',
          subtitle: '交互动效',
          icon: Icons.animation_outlined,
          color: _red,
        ),
        FeatureItem(
          title: '主题',
          subtitle: '明暗切换',
          icon: Icons.palette_outlined,
          color: _green,
        ),
        FeatureItem(
          title: '设置',
          subtitle: '个性化',
          icon: Icons.settings_outlined,
          color: _blue,
        ),
      ];

  @override
  List<DiscoverItem> getDiscoverItems() => const [
        DiscoverItem(
          title: 'Material 3 设计系统',
          description: '全面采用 Material You 设计语言，动态配色与现代化组件。',
          tag: '设计',
          icon: Icons.design_services_outlined,
          color: _seed,
        ),
        DiscoverItem(
          title: '响应式布局',
          description: '一套代码适配手机、平板与桌面，自动响应屏幕尺寸变化。',
          tag: '布局',
          icon: Icons.dashboard_outlined,
          color: _blue,
        ),
        DiscoverItem(
          title: '流畅动画',
          description: '内置丰富的隐式与显式动画，轻松打造丝滑交互体验。',
          tag: '动画',
          icon: Icons.bolt_outlined,
          color: _red,
        ),
        DiscoverItem(
          title: '跨平台编译',
          description: '同一套 Dart 代码编译为 Android、iOS、Web 及桌面应用。',
          tag: '跨平台',
          icon: Icons.devices_outlined,
          color: _green,
        ),
        DiscoverItem(
          title: '热重载',
          description: '毫秒级热重载，改完代码即刻看到效果，开发效率倍增。',
          tag: '开发',
          icon: Icons.electric_bolt_outlined,
          color: _orange,
        ),
        DiscoverItem(
          title: '丰富生态',
          description: '超过 25000+ 开源 package，覆盖几乎所有开发场景。',
          tag: '生态',
          icon: Icons.extension_outlined,
          color: _pink,
        ),
      ];

  @override
  List<ActivityItem> getActivities() => const [
        ActivityItem(
          title: '项目构建成功',
          time: '2 分钟前',
          icon: Icons.check_circle_outline,
          color: _green,
        ),
        ActivityItem(
          title: '主题配置已更新',
          time: '1 小时前',
          icon: Icons.palette_outlined,
          color: _seed,
        ),
        ActivityItem(
          title: '新增 6 个发现卡片',
          time: '昨天',
          icon: Icons.add_circle_outline,
          color: _blue,
        ),
      ];

  @override
  List<String> getDiscoverCategories() => const [
        '全部',
        '设计',
        '布局',
        '动画',
        '跨平台',
        '开发',
        '生态',
      ];
}
