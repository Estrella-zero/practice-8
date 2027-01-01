import 'package:flutter/material.dart';

import '../app/app_controller.dart';
import '../layout/app_metrics.dart';
import '../screens/badges_page.dart';
import '../screens/fitness_page.dart';
import '../screens/food_page.dart';
import '../screens/meal_page.dart';
import '../screens/profile_page.dart';
import '../screens/today_page.dart';
import '../theme/app_theme.dart';

/// 壳层：顶栏 56 + 左栏 + 内容区，整屏用当前模块的配色。
class AppShell extends StatelessWidget {
  const AppShell({super.key});

  @override
  Widget build(BuildContext context) {
    final AppController controller = AppScope.of(context);
    final AppSection section = controller.section;
    final ThemeData theme = AppTheme.themeFor(section.tone);
    final AppMetrics metrics = AppMetrics.of(context);

    return Theme(
      data: theme,
      child: Scaffold(
        backgroundColor: theme.colorScheme.surfaceContainerLow,
        body: SafeArea(
          child: Column(
            children: <Widget>[
              _TopBar(metrics: metrics),
              const Divider(height: 1),
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    _Rail(metrics: metrics),
                    const VerticalDivider(width: 1),
                    Expanded(
                      child: Center(
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            maxWidth: metrics.contentMaxWidth,
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(metrics.pagePadding),
                            child: AnimatedSwitcher(
                              duration: const Duration(milliseconds: 240),
                              switchInCurve: Curves.easeOutCubic,
                              switchOutCurve: Curves.easeInCubic,
                              transitionBuilder: (Widget child, Animation<double> animation) {
                                return FadeTransition(
                                  opacity: animation,
                                  child: SlideTransition(
                                    position: Tween<Offset>(
                                      begin: const Offset(0, 0.015),
                                      end: Offset.zero,
                                    ).animate(animation),
                                    child: child,
                                  ),
                                );
                              },
                              child: KeyedSubtree(
                                key: ValueKey<AppSection>(section),
                                child: _pageFor(section),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _pageFor(AppSection section) {
    return switch (section) {
      AppSection.today => const TodayPage(),
      AppSection.profile => const ProfilePage(),
      AppSection.food => const FoodPage(),
      AppSection.fitness => const FitnessPage(),
      AppSection.meal => const MealPage(),
      AppSection.badges => const BadgesPage(),
    };
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({required this.metrics});

  final AppMetrics metrics;

  @override
  Widget build(BuildContext context) {
    final AppController controller = AppScope.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;

    return SizedBox(
      height: metrics.isShort ? 48 : 56,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Row(
          children: <Widget>[
            if (metrics.topbarShowsHome)
              TextButton(
                onPressed: () => controller.showSection(AppSection.today),
                child: const Text('首页'),
              ),
            Expanded(
              child: Align(
                alignment: Alignment.centerLeft,
                child: TextButton(
                  onPressed: () => controller.showSection(controller.section),
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                  ),
                  child: Container(
                    padding: const EdgeInsets.only(bottom: 2),
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(color: scheme.primary, width: 2),
                      ),
                    ),
                    child: Text(
                      controller.section.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: text.labelLarge?.copyWith(
                        color: scheme.primary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            TextButton(
              onPressed: controller.back,
              child: const Text('返回'),
            ),
            if (metrics.topbarShowsStatus) const SizedBox(width: 8),
            if (metrics.topbarShowsStatus) const _StatusPill(),
            IconButton(
              onPressed: () => controller.showSection(AppSection.profile),
              tooltip: '个人中心',
              icon: const Icon(Icons.person_outline),
            ),
            IconButton(
              onPressed: controller.logout,
              tooltip: '退出登录',
              icon: const Icon(Icons.logout),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill();

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: scheme.surfaceContainer,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: scheme.primary,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            '本地数据',
            style: text.labelSmall?.copyWith(color: scheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

class _Rail extends StatelessWidget {
  const _Rail({required this.metrics});

  final AppMetrics metrics;

  @override
  Widget build(BuildContext context) {
    final AppController controller = AppScope.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;

    return SizedBox(
      width: metrics.railWidth,
      child: ColoredBox(
        color: scheme.surfaceContainerLowest,
        child: Scrollbar(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: metrics.railIsExtended ? 8 : 6,
              vertical: 8,
            ),
            child: Column(
              children: <Widget>[
                for (final AppSection section in AppSection.values)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: _RailItem(
                      section: section,
                      active: section == controller.section,
                      metrics: metrics,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RailItem extends StatelessWidget {
  const _RailItem({
    required this.section,
    required this.active,
    required this.metrics,
  });

  final AppSection section;
  final bool active;
  final AppMetrics metrics;

  @override
  Widget build(BuildContext context) {
    final AppController controller = AppScope.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;

    final Color fg = active ? scheme.onPrimaryContainer : scheme.onSurfaceVariant;
    final Widget icon = Icon(
      active ? section.selectedIcon : section.icon,
      size: 22,
      color: fg,
    );

    final (Widget content, double height, EdgeInsets padding) = switch (metrics) {
      _ when metrics.railIsExtended => (
        Row(
          children: <Widget>[
            icon,
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                section.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: text.labelLarge?.copyWith(color: fg),
              ),
            ),
          ],
        ),
        48.0,
        const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      ),
      _ when metrics.railShowsLabel => (
        Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            icon,
            const SizedBox(height: 4),
            Text(
              section.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: text.labelSmall?.copyWith(color: fg),
            ),
          ],
        ),
        60.0,
        const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
      ),
      _ => (
        Center(child: icon),
        48.0,
        EdgeInsets.zero,
      ),
    };

    return Tooltip(
      message: section.label,
      child: Material(
        color: active ? scheme.primaryContainer : Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => controller.showSection(section),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: height),
            child: Padding(padding: padding, child: content),
          ),
        ),
      ),
    );
  }
}
