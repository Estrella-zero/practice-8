import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../layout/app_metrics.dart';
import '../widgets/app_widgets.dart';

/// 8. 勋章收集
class BadgesPage extends StatelessWidget {
  const BadgesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final AppMetrics metrics = AppMetrics.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    const BadgeBoard board = MockData.badges;
    final double gap = metrics.sectionGap;

    return ListView(
      padding: EdgeInsets.zero,
      children: <Widget>[
        Text('勋章区', style: text.titleLarge),
        SizedBox(height: gap),
        Container(
          padding: EdgeInsets.all(metrics.cardPadding + 4),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: <Color>[
                scheme.primaryContainer,
                scheme.tertiaryContainer,
              ],
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                '连续坚持',
                style: text.labelLarge?.copyWith(
                  color: scheme.onPrimaryContainer,
                ),
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: <Widget>[
                  Text(
                    '${board.streak}',
                    style: text.displaySmall?.copyWith(
                      fontSize: metrics.bigNumberSize,
                      height: 1.15,
                      color: scheme.onPrimaryContainer,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '天',
                    style: text.bodyMedium?.copyWith(
                      color: scheme.onPrimaryContainer.withValues(alpha: 0.8),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(height: gap),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: scheme.surfaceContainerLow,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: scheme.outlineVariant),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                '等级规则',
                style: text.titleSmall?.copyWith(
                  color: scheme.onSurface,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              for (final String line in const <String>[
                '坚持 1 天 ＝ 入门级',
                '坚持 10 天 ＝ 一枚勋章',
                '坚持 20 天 ＝ 下一枚勋章',
                '成就勋章：可扩展（早起 / 步数 / 记录）',
              ])
                Padding(
                  padding: const EdgeInsets.only(bottom: 2),
                  child: Text(
                    line,
                    style: text.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                      height: 1.5,
                    ),
                  ),
                ),
            ],
          ),
        ),
        SizedBox(height: gap),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: <Widget>[
              for (final BadgeLevel level in board.levels) ...<Widget>[
                LevelBadge(label: level.name, tier: level.tier),
                const SizedBox(width: 8),
              ],
            ],
          ),
        ),
        SizedBox(height: gap),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: board.grid.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: metrics.badgeColumns,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            // 两行标题 + 状态文字，随系统字体缩放一起长高，避免小屏挤压。
            mainAxisExtent: 28 + 56 * MediaQuery.textScalerOf(context).scale(1),
          ),
          itemBuilder: (BuildContext context, int index) {
            return _BadgeCell(cell: board.grid[index]);
          },
        ),
        SizedBox(height: gap),
      ],
    );
  }
}

class _BadgeCell extends StatelessWidget {
  const _BadgeCell({required this.cell});

  final BadgeCell cell;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    final bool locked = cell.earned != true;
    final String status = switch (cell.earned) {
      true => '已获得',
      false => '未获得',
      null => '待扩展',
    };

    final Widget content = Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: locked ? scheme.surfaceContainerHigh : scheme.primaryContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            cell.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: text.titleSmall?.copyWith(
              color: locked ? scheme.onSurfaceVariant : scheme.onPrimaryContainer,
            ),
          ),
          const Spacer(),
          Text(
            status,
            style: text.bodySmall?.copyWith(
              color: (locked
                      ? scheme.onSurfaceVariant
                      : scheme.onPrimaryContainer)
                  .withValues(alpha: 0.7),
            ),
          ),
        ],
      ),
    );

    return locked ? Opacity(opacity: 0.6, child: content) : content;
  }
}
