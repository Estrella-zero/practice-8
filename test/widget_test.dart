import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:campus_slim/main.dart';

void main() {
  testWidgets('封面页渲染并可进入登录页', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const CampusSlimApp());
    await tester.pumpAndSettle();

    expect(find.text('校园健康减脂\n管理'), findsOneWidget);

    await tester.tap(find.text('来和我们一起开始吧'));
    await tester.pumpAndSettle();

    expect(find.text('登录 / 注册'), findsOneWidget);
  });
}
