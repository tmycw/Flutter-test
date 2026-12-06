import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/ui/section_header.dart';
import '../../../core/ui/snackbar_ext.dart';
import '../../../data/models/activity_item.dart';
import '../../../data/models/feature_item.dart';
import '../../../data/providers.dart';

/// 首页（View 层：只负责展示与转发事件，数据通过 ref.watch 获取）
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final features = ref.watch(contentRepositoryProvider).getFeatures();
    final activities = ref.watch(contentRepositoryProvider).getActivities();

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.appName),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            tooltip: '通知',
            onPressed: () => context.showMessage('暂无新通知'),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _HeroCard(),
              const SizedBox(height: 28),
              const SectionHeader(title: '快捷入口', subtitle: '探索应用的核心功能'),
              const SizedBox(height: 16),
              _FeatureGrid(features: features),
              const SizedBox(height: 28),
              const SectionHeader(title: '最近活动', subtitle: '看看最近发生了什么'),
              const SizedBox(height: 16),
              _ActivityList(activities: activities),
              const SizedBox(height: 28),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => context.showMessage(' Demo 应用运行正常 🎉'),
                  icon: const Icon(Icons.rocket_launch_outlined),
                  label: const Text('体验更多功能'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppTheme.heroRadius),
        gradient: const LinearGradient(
          colors: [Color(0xFF6750A4), Color(0xFF9C77D4)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF6750A4).withValues(alpha: 0.28),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -20,
            top: -30,
            child: Icon(
              Icons.flutter_dash,
              size: 160,
              color: Colors.white.withValues(alpha: 0.12),
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _HeroBadge(),
                SizedBox(height: 16),
                Text(
                  '你好，开发者！',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  '欢迎体验这个跨平台 Demo 应用，\n一套代码，构建 Android 与 iOS。',
                  style: TextStyle(
                    color: Color(0xD9FFFFFF),
                    fontSize: 14,
                    height: 1.6,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroBadge extends StatelessWidget {
  const _HeroBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Text(
        'Flutter 3.44 · Material 3',
        style: TextStyle(color: Colors.white, fontSize: 12),
      ),
    );
  }
}

class _FeatureGrid extends StatelessWidget {
  const _FeatureGrid({required this.features});

  final List<FeatureItem> features;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 14,
        mainAxisSpacing: 14,
        childAspectRatio: 1.5,
      ),
      itemCount: features.length,
      itemBuilder: (context, index) {
        final item = features[index];
        return Card(
          child: InkWell(
            onTap: () => context.showMessage('打开「${item.title}」'),
            borderRadius: BorderRadius.circular(AppTheme.cardRadius),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _FeatureIcon(item: item),
                  const SizedBox(height: 10),
                  Text(
                    item.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    item.subtitle,
                    style: TextStyle(
                      fontSize: 11,
                      color: Theme.of(context)
                          .colorScheme
                          .onSurface
                          .withValues(alpha: 0.5),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _FeatureIcon extends StatelessWidget {
  const _FeatureIcon({required this.item});

  final FeatureItem item;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(9),
      decoration: BoxDecoration(
        color: item.color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(item.icon, color: item.color, size: 22),
    );
  }
}

class _ActivityList extends StatelessWidget {
  const _ActivityList({required this.activities});

  final List<ActivityItem> activities;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: [
          for (var i = 0; i < activities.length; i++) ...[
            _ActivityTile(item: activities[i]),
            if (i < activities.length - 1)
              const Divider(height: 1, indent: 72, endIndent: 16),
          ],
        ],
      ),
    );
  }
}

class _ActivityTile extends StatelessWidget {
  const _ActivityTile({required this.item});

  final ActivityItem item;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: item.color.withValues(alpha: 0.12),
        child: Icon(item.icon, color: item.color, size: 20),
      ),
      title: Text(item.title, style: const TextStyle(fontSize: 14)),
      trailing: Text(
        item.time,
        style: TextStyle(
          fontSize: 11,
          color: Theme.of(context)
              .colorScheme
              .onSurface
              .withValues(alpha: 0.45),
        ),
      ),
      onTap: () => context.showMessage(item.title),
    );
  }
}
