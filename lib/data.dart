import 'package:flutter/material.dart';

/// 首页功能入口
class FeatureItem {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;

  const FeatureItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
  });
}

const List<FeatureItem> kFeatures = [
  FeatureItem(
    title: '组件库',
    subtitle: '40+ 常用组件',
    icon: Icons.widgets_outlined,
    color: Color(0xFF6750A4),
  ),
  FeatureItem(
    title: '动画',
    subtitle: '交互动效',
    icon: Icons.animation_outlined,
    color: Color(0xFFFF6B6B),
  ),
  FeatureItem(
    title: '主题',
    subtitle: '明暗切换',
    icon: Icons.palette_outlined,
    color: Color(0xFF00BFA5),
  ),
  FeatureItem(
    title: '设置',
    subtitle: '个性化',
    icon: Icons.settings_outlined,
    color: Color(0xFF4A90E2),
  ),
];

/// 发现页卡片数据
class DiscoverItem {
  final String title;
  final String description;
  final String tag;
  final IconData icon;
  final Color color;

  const DiscoverItem({
    required this.title,
    required this.description,
    required this.tag,
    required this.icon,
    required this.color,
  });
}

const List<DiscoverItem> kDiscoverItems = [
  DiscoverItem(
    title: 'Material 3 设计系统',
    description: '全面采用 Material You 设计语言，动态配色与现代化组件。',
    tag: '设计',
    icon: Icons.design_services_outlined,
    color: Color(0xFF6750A4),
  ),
  DiscoverItem(
    title: '响应式布局',
    description: '一套代码适配手机、平板与桌面，自动响应屏幕尺寸变化。',
    tag: '布局',
    icon: Icons.dashboard_outlined,
    color: Color(0xFF4A90E2),
  ),
  DiscoverItem(
    title: '流畅动画',
    description: '内置丰富的隐式与显式动画，轻松打造丝滑交互体验。',
    tag: '动画',
    icon: Icons.bolt_outlined,
    color: Color(0xFFFF6B6B),
  ),
  DiscoverItem(
    title: '跨平台编译',
    description: '同一套 Dart 代码编译为 Android、iOS、Web 及桌面应用。',
    tag: '跨平台',
    icon: Icons.devices_outlined,
    color: Color(0xFF00BFA5),
  ),
  DiscoverItem(
    title: '热重载',
    description: '毫秒级热重载，改完代码即刻看到效果，开发效率倍增。',
    tag: '开发',
    icon: Icons.electric_bolt_outlined,
    color: Color(0xFFFFA726),
  ),
  DiscoverItem(
    title: '丰富生态',
    description: '超过 25000+ 开源 package，覆盖几乎所有开发场景。',
    tag: '生态',
    icon: Icons.extension_outlined,
    color: Color(0xFFEC407A),
  ),
];

/// 最近活动数据
class ActivityItem {
  final String title;
  final String time;
  final IconData icon;
  final Color color;

  const ActivityItem({
    required this.title,
    required this.time,
    required this.icon,
    required this.color,
  });
}

const List<ActivityItem> kActivities = [
  ActivityItem(
    title: '项目构建成功',
    time: '2 分钟前',
    icon: Icons.check_circle_outline,
    color: Color(0xFF00BFA5),
  ),
  ActivityItem(
    title: '主题配置已更新',
    time: '1 小时前',
    icon: Icons.palette_outlined,
    color: Color(0xFF6750A4),
  ),
  ActivityItem(
    title: '新增 6 个发现卡片',
    time: '昨天',
    icon: Icons.add_circle_outline,
    color: Color(0xFF4A90E2),
  ),
];
