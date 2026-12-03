import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_demo_app/main.dart';

void main() {
  testWidgets('应用启动冒烟测试', (WidgetTester tester) async {
    await tester.pumpWidget(const DemoApp());
    expect(find.text('Flutter 实验室'), findsWidgets);
    expect(find.byType(NavigationBar), findsOneWidget);
  });
}
