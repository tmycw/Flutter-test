import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/constants.dart';
import '../features/components/presentation/components_screen.dart';
import '../features/discover/presentation/discover_screen.dart';
import '../features/home/presentation/home_screen.dart';
import '../features/profile/presentation/profile_screen.dart';
import '../features/stock/presentation/stock_screen.dart';

/// 底部导航项定义（集中管理，视图与路径一一对应）
const _destinations = [
  NavigationDestination(
    icon: Icon(Icons.home_outlined),
    selectedIcon: Icon(Icons.home),
    label: '首页',
  ),
  NavigationDestination(
    icon: Icon(Icons.widgets_outlined),
    selectedIcon: Icon(Icons.widgets),
    label: '组件',
  ),
  NavigationDestination(
    icon: Icon(Icons.explore_outlined),
    selectedIcon: Icon(Icons.explore),
    label: '发现',
  ),
  NavigationDestination(
    icon: Icon(Icons.show_chart),
    selectedIcon: Icon(Icons.query_stats),
    label: '行情',
  ),
  NavigationDestination(
    icon: Icon(Icons.person_outline),
    selectedIcon: Icon(Icons.person),
    label: '我的',
  ),
];

const _routes = [
  AppConstants.routeHome,
  AppConstants.routeComponents,
  AppConstants.routeDiscover,
  AppConstants.routeStock,
  AppConstants.routeProfile,
];

/// 路由 Provider：声明式路由 + ShellRoute 保持底部导航跨页面常驻。
final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    // Web 端读取 ?page= 参数定位初始页，保持截图脚本兼容
    initialLocation: _initialLocation(),
    routes: [
      ShellRoute(
        builder: (context, state, child) => _AppShell(child: child),
        routes: [
          GoRoute(
            path: AppConstants.routeHome,
            builder: (_, __) => const HomeScreen(),
          ),
          GoRoute(
            path: AppConstants.routeComponents,
            builder: (_, __) => const ComponentsScreen(),
          ),
          GoRoute(
            path: AppConstants.routeDiscover,
            builder: (_, __) => const DiscoverScreen(),
          ),
          GoRoute(
            path: AppConstants.routeStock,
            builder: (_, __) => const StockScreen(),
          ),
          GoRoute(
            path: AppConstants.routeProfile,
            builder: (_, __) => const ProfileScreen(),
          ),
        ],
      ),
    ],
  );
});

String _initialLocation() {
  if (!kIsWeb) return AppConstants.routeHome;
  final page = Uri.base.queryParameters[AppConstants.queryPage];
  return switch (page) {
    'components' => AppConstants.routeComponents,
    'discover' => AppConstants.routeDiscover,
    'stock' => AppConstants.routeStock,
    'profile' => AppConstants.routeProfile,
    _ => AppConstants.routeHome,
  };
}

/// 应用外壳：底部导航 + 当前页面（常驻，切页不重建 shell）
class _AppShell extends ConsumerWidget {
  const _AppShell({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final location = GoRouterState.of(context).uri.path;
    final index = _routes.indexOf(location);
    final safeIndex = index < 0 ? 0 : index;

    return Scaffold(
      body: child,
      bottomNavigationBar: NavigationBar(
        destinations: _destinations,
        selectedIndex: safeIndex,
        onDestinationSelected: (i) => context.go(_routes[i]),
      ),
    );
  }
}
