import 'package:flutter/material.dart';

import 'app/app_controller.dart';
import 'app/app_shell.dart';
import 'screens/cover_page.dart';
import 'screens/login_page.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const CampusSlimApp());
}

class CampusSlimApp extends StatefulWidget {
  const CampusSlimApp({super.key});

  @override
  State<CampusSlimApp> createState() => _CampusSlimAppState();
}

class _CampusSlimAppState extends State<CampusSlimApp> {
  final AppController _controller = AppController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppScope(
      controller: _controller,
      child: MaterialApp(
        title: '校园健康减脂',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.themeFor(ModuleTone.brand),
        // 手机响应式：整页铺满手机屏；宽屏（Web / 平板）居中收窄到 480dp。
        builder: (BuildContext context, Widget? child) {
          return MediaQuery.withClampedTextScaling(
            maxScaleFactor: 1.3,
            child: ColoredBox(
              color: const Color(0xFFE6E0E9),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 480),
                  child: child ?? const SizedBox.shrink(),
                ),
              ),
            ),
          );
        },
        home: const _RootView(),
      ),
    );
  }
}

class _RootView extends StatelessWidget {
  const _RootView();

  @override
  Widget build(BuildContext context) {
    final AppController controller = AppScope.of(context);
    final AppPage page = controller.page;

    return PopScope(
      canPop: page == AppPage.cover,
      onPopInvokedWithResult: (bool didPop, Object? result) {
        if (didPop) return;
        controller.handleSystemBack();
      },
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 240),
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeInCubic,
        child: switch (page) {
          AppPage.cover => const CoverPage(key: ValueKey<String>('cover')),
          AppPage.login => const LoginPage(key: ValueKey<String>('login')),
          AppPage.shell => const AppShell(key: ValueKey<String>('shell')),
        },
      ),
    );
  }
}
