import 'package:flutter/material.dart';

import '../app/app_controller.dart';
import '../data/mock_data.dart';
import '../layout/app_metrics.dart';
import '../widgets/app_widgets.dart';

/// 4. 个人中心
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final AppController controller = AppScope.of(context);
    final AppMetrics metrics = AppMetrics.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;

    final Widget header = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        _AvatarCard(controller: controller, metrics: metrics),
        SizedBox(height: metrics.sectionGap),
        _LevelStrip(),
      ],
    );

    final Widget details = _InfoList(controller: controller);

    return ListView(
      padding: EdgeInsets.zero,
      children: <Widget>[
        if (metrics.isWide)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Expanded(flex: 2, child: header),
              SizedBox(width: metrics.sectionGap),
              Expanded(flex: 3, child: details),
            ],
          )
        else ...<Widget>[
          header,
          SizedBox(height: metrics.sectionGap),
          details,
        ],
        SizedBox(height: metrics.sectionGap),
        Center(
          child: Text(
            controller.guest ? '游客模式 · 数据仅保存在本机' : '数据仅保存在本机（演示）',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
        ),
        SizedBox(height: metrics.sectionGap),
      ],
    );
  }
}

class _AvatarCard extends StatelessWidget {
  const _AvatarCard({required this.controller, required this.metrics});

  final AppController controller;
  final AppMetrics metrics;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    final double size = metrics.isCompact ? 56 : 72;
    final String letter = controller.nickname.isEmpty
        ? '李'
        : controller.nickname.substring(0, 1);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          Container(
            width: size,
            height: size,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: scheme.primaryContainer,
              shape: BoxShape.circle,
            ),
            child: Text(
              letter,
              style: text.headlineSmall?.copyWith(
                fontSize: size * 0.4,
                color: scheme.onPrimaryContainer,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  controller.nickname,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: text.titleLarge?.copyWith(color: scheme.onSurface),
                ),
                const SizedBox(height: 4),
                Wrap(
                  spacing: 4,
                  children: <Widget>[
                    TextButton(
                      onPressed: () => _toast(context, '上传照片（演示占位）'),
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                      ),
                      child: const Text('上传照片'),
                    ),
                    TextButton(
                      onPressed: () => _toast(context, '生成头像（演示占位）'),
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                      ),
                      child: const Text('生成头像'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _toast(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}

class _LevelStrip extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final List<BadgeLevel> levels = MockData.badges.levels.reversed.toList();
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: <Widget>[
          for (final BadgeLevel level in levels) ...<Widget>[
            LevelBadge(
              label: 'Lv.${level.tier} ${level.name.replaceFirst('坚持 ', '')}',
              tier: level.tier,
            ),
            const SizedBox(width: 8),
          ],
        ],
      ),
    );
  }
}

class _InfoList extends StatelessWidget {
  const _InfoList({required this.controller});

  final AppController controller;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;

    Widget plain(String label, String value, {bool muted = false}) {
      return _InfoRow(
        label: label,
        child: Text(
          value,
          style: text.bodyMedium?.copyWith(
            color: muted ? scheme.onSurfaceVariant : scheme.onSurface,
          ),
        ),
      );
    }

    Widget tags(String label, List<String> values) {
      return _InfoRow(
        label: label,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Wrap(
            spacing: 4,
            runSpacing: 4,
            children: <Widget>[
              for (final String value in values) TagChip(label: value),
            ],
          ),
        ),
      );
    }

    final List<Widget> rows = <Widget>[
      plain('昵称', controller.nickname),
      plain('手机号', controller.phone),
      plain(
        '邮箱',
        controller.email.isEmpty ? '未填写' : controller.email,
        muted: controller.email.isEmpty,
      ),
      plain('身高', MockData.height),
      plain('体重', MockData.weight),
      plain('目标', MockData.goal),
      tags('偏好饮食', MockData.diet),
      tags('偏好运动', MockData.sport),
    ];

    return Container(
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: scheme.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: <Widget>[
          for (int i = 0; i < rows.length; i++) ...<Widget>[
            rows[i],
            if (i != rows.length - 1) const Divider(height: 1),
          ],
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.child});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          SizedBox(
            width: 72,
            child: Text(
              label,
              style: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(child: child),
          Icon(
            Icons.chevron_right,
            size: 18,
            color: scheme.onSurfaceVariant,
          ),
        ],
      ),
    );
  }
}
