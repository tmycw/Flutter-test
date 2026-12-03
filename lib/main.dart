import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app_theme.dart';
import 'screens/home_screen.dart';
import 'screens/components_screen.dart';
import 'screens/discover_screen.dart';
import 'screens/profile_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  runApp(const DemoApp());
}

/// 应用根组件
class DemoApp extends StatefulWidget {
  const DemoApp({super.key});

  @override
  State<DemoApp> createState() => _DemoAppState();
}

class _DemoAppState extends State<DemoApp> {
  // Web 端支持通过 URL 查询参数指定初始页与主题，便于自动化截图/展示：
  //   ?page=home|components|discover|profile&theme=light|dark|system
  // 移动端无查询参数时保持默认（首页 + 跟随系统）。
  ThemeMode _themeMode = ThemeMode.system;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    if (kIsWeb) {
      final uri = Uri.base;
      switch (uri.queryParameters['page']) {
        case 'components':
          _currentIndex = 1;
          break;
        case 'discover':
          _currentIndex = 2;
          break;
        case 'profile':
          _currentIndex = 3;
          break;
      }
      switch (uri.queryParameters['theme']) {
        case 'light':
          _themeMode = ThemeMode.light;
          break;
        case 'dark':
          _themeMode = ThemeMode.dark;
          break;
      }
    }
  }

  static const List<NavigationDestination> _destinations = [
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
      icon: Icon(Icons.person_outline),
      selectedIcon: Icon(Icons.person),
      label: '我的',
    ),
  ];

  static const List<Widget> _pages = [
    HomeScreen(),
    ComponentsScreen(),
    DiscoverScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter 实验室',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: _themeMode,
      home: Scaffold(
        body: IndexedStack(
          index: _currentIndex,
          children: [
            ..._pages,
            ProfileScreen(
              themeMode: _themeMode,
              onThemeChanged: (mode) {
                if (mode != null) setState(() => _themeMode = mode);
              },
              onReset: () => setState(() => _themeMode = ThemeMode.system),
            ),
          ],
        ),
        bottomNavigationBar: NavigationBar(
          destinations: _destinations,
          selectedIndex: _currentIndex,
          onDestinationSelected: (index) =>
              setState(() => _currentIndex = index),
        ),
      ),
    );
  }
}
