import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:campus_slim/app/app_controller.dart';
import 'package:campus_slim/app/app_shell.dart';
import 'package:campus_slim/main.dart';

/// 8 个页面 × 6 种屏宽/屏高 + 1.3 倍字体下的布局冒烟测试。
/// 任何 RenderFlex overflow / 布局异常都会让用例失败。
void main() {
  const List<({String name, Size size})> viewports = <({String name, Size size})>[
    (name: '小屏 320×568', size: Size(320, 568)),
    (name: '基准 375×812', size: Size(375, 812)),
    (name: '刘海屏 390×844', size: Size(390, 844)),
    (name: '横屏 812×375', size: Size(812, 375)),
    (name: '平板竖 768×1024', size: Size(768, 1024)),
    (name: '平板横 1024×768', size: Size(1024, 768)),
  ];

  Future<void> setViewport(WidgetTester tester, Size size) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
  }

  Future<void> enterShell(WidgetTester tester) async {
    await tester.pumpWidget(const CampusSlimApp());
    await tester.pumpAndSettle();

    final Finder start = find.text('来和我们一起开始吧');
    await tester.ensureVisible(start);
    await tester.pumpAndSettle();
    await tester.tap(start);
    await tester.pumpAndSettle();

    final Finder create = find.widgetWithText(FilledButton, '创建');
    await tester.ensureVisible(create);
    await tester.pumpAndSettle();
    await tester.tap(create);
    await tester.pumpAndSettle();
    expect(find.byType(AppShell), findsOneWidget);
  }

  for (final ({String name, Size size}) viewport in viewports) {
    testWidgets('8 屏在 ${viewport.name} 下不溢出', (WidgetTester tester) async {
      await setViewport(tester, viewport.size);
      await enterShell(tester);

      for (final AppSection section in AppSection.values) {
        final Finder item = find.byTooltip(section.label).first;
        await tester.ensureVisible(item);
        await tester.pumpAndSettle();
        await tester.tap(item);
        await tester.pumpAndSettle();
        expect(
          tester.takeException(),
          isNull,
          reason: '${section.label} 在 ${viewport.name} 下出现布局异常',
        );
      }
    });
  }

  testWidgets('1.3 倍系统字体在 375×812 下不溢出', (WidgetTester tester) async {
    await setViewport(tester, const Size(375, 812));
    tester.platformDispatcher.textScaleFactorTestValue = 1.3;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    await enterShell(tester);
    for (final AppSection section in AppSection.values) {
      final Finder item = find.byTooltip(section.label).first;
      await tester.ensureVisible(item);
      await tester.pumpAndSettle();
      await tester.tap(item);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    }
  });
}
