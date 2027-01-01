import 'package:flutter/material.dart';

import '../app/app_controller.dart';
import '../layout/app_metrics.dart';

/// 1. 封面页
class CoverPage extends StatelessWidget {
  const CoverPage({super.key});

  @override
  Widget build(BuildContext context) {
    final AppMetrics metrics = AppMetrics.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    final double horizontal = metrics.isCompact ? 20 : 24;

    return Scaffold(
      body: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: <Color>[
              scheme.primaryContainer,
              scheme.tertiaryContainer.withValues(alpha: 0.55),
              scheme.surfaceContainerLow,
            ],
            stops: const <double>[0, 0.45, 1],
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              return SingleChildScrollView(
                padding: EdgeInsets.symmetric(
                  horizontal: horizontal,
                  vertical: 24,
                ),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight - 48,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          _BrandRow(metrics: metrics),
                          const SizedBox(height: 6),
                          Text(
                            '学生 · 食堂 · 外卖 · 运动',
                            style: text.labelMedium?.copyWith(
                              color: scheme.onPrimaryContainer.withValues(
                                alpha: 0.7,
                              ),
                            ),
                          ),
                          SizedBox(height: metrics.isShort ? 20 : 32),
                          Text(
                            '校园健康减脂\n管理',
                            style: text.displaySmall?.copyWith(
                              fontSize: metrics.heroTitleSize,
                              height: 1.22,
                              color: scheme.onPrimaryContainer,
                            ),
                          ),
                          const SizedBox(height: 8),
                          ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 300),
                            child: Text(
                              '在食堂的诱惑中找到自己的健康之路，在外卖中找到最优搭配',
                              style: text.bodyLarge?.copyWith(
                                color: scheme.onPrimaryContainer.withValues(
                                  alpha: 0.85,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 24),
                        child: SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: FilledButton(
                            onPressed: AppScope.of(context).openLogin,
                            child: const Text('来和我们一起开始吧'),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _BrandRow extends StatelessWidget {
  const _BrandRow({required this.metrics});

  final AppMetrics metrics;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        _BrandTile(text: '校园', metrics: metrics),
        const SizedBox(width: 8),
        _BrandTile(text: '减脂', metrics: metrics),
      ],
    );
  }
}

class _BrandTile extends StatelessWidget {
  const _BrandTile({required this.text, required this.metrics});

  final String text;
  final AppMetrics metrics;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme theme = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        color: scheme.onPrimaryContainer,
        borderRadius: BorderRadius.circular(16),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.18),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Text(
        text,
        style: theme.displaySmall?.copyWith(
          fontSize: metrics.isShort ? 26 : 32,
          height: 1.25,
          fontWeight: FontWeight.w500,
          letterSpacing: 4,
          color: scheme.primaryContainer,
        ),
      ),
    );
  }
}
