import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../layout/app_metrics.dart';
import '../widgets/app_widgets.dart';

enum _AnalysisStage { idle, analyzing, done }

/// 5. 美食能量计算
class FoodPage extends StatefulWidget {
  const FoodPage({super.key});

  @override
  State<FoodPage> createState() => _FoodPageState();
}

class _FoodPageState extends State<FoodPage> {
  _AnalysisStage _stage = _AnalysisStage.idle;

  static const List<String> _fitLabels = <String>[
    'cover',
    'contain',
    'fill',
    'fitW',
    'fitH',
    'none',
    'scaleDn',
  ];

  Future<void> _analyze() async {
    if (_stage == _AnalysisStage.analyzing) return;
    setState(() => _stage = _AnalysisStage.analyzing);
    await Future<void>.delayed(const Duration(milliseconds: 900));
    if (!mounted) return;
    setState(() => _stage = _AnalysisStage.done);
  }

  @override
  Widget build(BuildContext context) {
    final AppMetrics metrics = AppMetrics.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    const FoodAnalysis analysis = MockData.analysis;
    final double gap = metrics.sectionGap;

    final ButtonStyle denseOutlined = OutlinedButton.styleFrom(
      padding: const EdgeInsets.symmetric(horizontal: 8),
    );

    final Widget uploadActions = metrics.isCompact
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              OutlinedButton(
                onPressed: _analyze,
                style: denseOutlined,
                child: const Text('拍照'),
              ),
              const SizedBox(height: 8),
              OutlinedButton(
                onPressed: _analyze,
                style: denseOutlined,
                child: const Text('本地图片'),
              ),
              TextButton(
                onPressed: _analyze,
                child: const Text('微信图片'),
              ),
            ],
          )
        : Row(
            children: <Widget>[
              Expanded(
                child: OutlinedButton(
                  onPressed: _analyze,
                  style: denseOutlined,
                  child: const Text('拍照'),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton(
                  onPressed: _analyze,
                  style: denseOutlined,
                  child: const Text('本地图片'),
                ),
              ),
              Expanded(
                child: TextButton(
                  onPressed: _analyze,
                  child: const Text('微信图片'),
                ),
              ),
            ],
          );

    return ListView(
      padding: EdgeInsets.zero,
      children: <Widget>[
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: scheme.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: scheme.outline),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Text('上传', style: text.titleSmall),
              const SizedBox(height: 4),
              Text(
                '请上传图片或食物正面',
                style: text.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 12),
              DashedBox(
                radius: 12,
                height: metrics.isShort ? 72 : 96,
                padding: EdgeInsets.zero,
                child: Center(
                  child: Text(
                    'Image（放大预览占位）',
                    style: text.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              uploadActions,
            ],
          ),
        ),
        SizedBox(height: gap),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: <Widget>[
            for (final String label in _fitLabels)
              DashedBox(
                radius: 8,
                height: 40,
                padding: EdgeInsets.zero,
                child: SizedBox(
                  width: 48,
                  child: Center(
                    child: Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: text.labelSmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
        SizedBox(height: gap),
        _AnalysisCard(stage: _stage),
        if (_stage == _AnalysisStage.done) ...<Widget>[
          SizedBox(height: gap),
          OutlineCard(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Text('识别到的食物清单', style: text.titleSmall),
                const SizedBox(height: 4),
                for (int i = 0; i < analysis.foods.length; i++) ...<Widget>[
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: Row(
                      children: <Widget>[
                        Expanded(
                          child: Text(
                            analysis.foods[i].name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: text.bodyMedium?.copyWith(
                              color: scheme.onSurface,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '${analysis.foods[i].kcal} 卡',
                          style: text.bodyMedium?.copyWith(
                            color: scheme.primary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (i != analysis.foods.length - 1) const Divider(height: 1),
                ],
              ],
            ),
          ),
          SizedBox(height: gap),
          if (metrics.isCompact)
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                _SuggestionCard(title: '建议多吃', items: analysis.more, selected: true),
                const SizedBox(height: 8),
                _SuggestionCard(title: '建议少吃', items: analysis.less, selected: false),
              ],
            )
          else
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Expanded(
                  child: _SuggestionCard(
                    title: '建议多吃',
                    items: analysis.more,
                    selected: true,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _SuggestionCard(
                    title: '建议少吃',
                    items: analysis.less,
                    selected: false,
                  ),
                ),
              ],
            ),
          SizedBox(height: gap),
          OutlineCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text('搭配建议', style: text.titleSmall),
                const SizedBox(height: 4),
                Text(
                  analysis.pairing,
                  style: text.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: gap),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: scheme.secondaryContainer,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  '建议进食顺序',
                  style: text.titleSmall?.copyWith(
                    color: scheme.onSecondaryContainer,
                  ),
                ),
                const SizedBox(height: 8),
                for (final String step in analysis.order)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Text(
                      step,
                      style: text.bodyMedium?.copyWith(
                        color: scheme.onSecondaryContainer,
                        height: 1.5,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
        SizedBox(height: gap),
      ],
    );
  }
}

class _AnalysisCard extends StatelessWidget {
  const _AnalysisCard({required this.stage});

  final _AnalysisStage stage;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    final bool analyzing = stage == _AnalysisStage.analyzing;
    final String status = switch (stage) {
      _AnalysisStage.idle => 'AI 分析 · 待上传图片',
      _AnalysisStage.analyzing => 'AI 分析中 · 识别食物与热量',
      _AnalysisStage.done =>
        'AI 分析完成 · ${MockData.analysis.foods.length} 种食物，共 '
            '${MockData.analysis.totalKcal} 卡',
    };

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: scheme.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            children: <Widget>[
              if (analyzing) ...<Widget>[
                SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: scheme.primary,
                    backgroundColor: scheme.outlineVariant,
                  ),
                ),
                const SizedBox(width: 12),
              ],
              Expanded(
                child: Text(
                  status,
                  style: text.bodyMedium?.copyWith(color: scheme.onSurface),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(2),
            child: LinearProgressIndicator(
              minHeight: 4,
              value: switch (stage) {
                _AnalysisStage.idle => 0,
                _AnalysisStage.analyzing => null,
                _AnalysisStage.done => 1,
              },
              color: scheme.primary,
              backgroundColor: scheme.surfaceContainerHighest,
            ),
          ),
        ],
      ),
    );
  }
}

class _SuggestionCard extends StatelessWidget {
  const _SuggestionCard({
    required this.title,
    required this.items,
    required this.selected,
  });

  final String title;
  final List<String> items;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final TextTheme text = Theme.of(context).textTheme;
    return OutlineCard(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(title, style: text.titleSmall),
          const SizedBox(height: 8),
          Wrap(
            spacing: 4,
            runSpacing: 4,
            children: <Widget>[
              for (final String item in items)
                TagChip(label: item, selected: selected),
            ],
          ),
        ],
      ),
    );
  }
}
