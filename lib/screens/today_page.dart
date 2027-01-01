import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../layout/app_metrics.dart';
import '../widgets/app_widgets.dart';

/// 3. 今日详情
class TodayPage extends StatefulWidget {
  const TodayPage({super.key});

  @override
  State<TodayPage> createState() => _TodayPageState();
}

class _TodayPageState extends State<TodayPage> {
  Future<void> _refresh() async {
    await Future<void>.delayed(const Duration(milliseconds: 650));
    if (!mounted) return;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final AppMetrics metrics = AppMetrics.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    const TodayStats stats = MockData.today;
    final double gap = metrics.sectionGap;

    final Widget burned = StatTile(
      label: '已消耗',
      value: stats.burned,
      unit: '卡',
      background: scheme.secondaryContainer,
      foreground: scheme.onSecondaryContainer,
      valueSize: metrics.mediumNumberSize,
    );

    final Widget spent = StatTile(
      label: '花费',
      value: stats.spent,
      unit: '元',
      background: scheme.tertiaryContainer,
      foreground: scheme.onTertiaryContainer,
      valueSize: metrics.mediumNumberSize,
    );

    final Widget basal = StatTile(
      label: '人体自身消耗（基础代谢 + 日常呼吸活动）',
      value: stats.basal,
      unit: '卡',
      background: scheme.surfaceContainerHighest,
      foreground: scheme.onSurface,
      valueSize: metrics.mediumNumberSize,
    );

    return RefreshIndicator(
      onRefresh: _refresh,
      color: scheme.primary,
      backgroundColor: scheme.surface,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.zero,
        children: <Widget>[
          Text(
            '↓ 下拉刷新',
            textAlign: TextAlign.center,
            style: text.labelMedium?.copyWith(color: scheme.onSurfaceVariant),
          ),
          SizedBox(height: gap),
          StatTile(
            label: '今日已吃',
            value: stats.eaten,
            unit: '大卡',
            background: scheme.primaryContainer,
            foreground: scheme.onPrimaryContainer,
            valueSize: metrics.bigNumberSize,
          ),
          SizedBox(height: gap),
          if (metrics.statsInOneRow)
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Expanded(child: burned),
                  const SizedBox(width: 8),
                  Expanded(child: spent),
                  const SizedBox(width: 8),
                  Expanded(child: basal),
                ],
              ),
            )
          else ...<Widget>[
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Expanded(child: burned),
                  const SizedBox(width: 8),
                  Expanded(child: spent),
                ],
              ),
            ),
            const SizedBox(height: 8),
            basal,
          ],
          SizedBox(height: gap),
          DashedBox(
            radius: 12,
            fill: scheme.surfaceContainerHighest,
            padding: EdgeInsets.all(metrics.cardPadding),
            child: Column(
              children: <Widget>[
                Text(
                  '快速输入：早餐 / 午餐 / 晚餐 / 运动',
                  textAlign: TextAlign.center,
                  style: text.labelLarge?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '点击后仅作占位',
                  textAlign: TextAlign.center,
                  style: text.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: gap),
        ],
      ),
    );
  }
}
