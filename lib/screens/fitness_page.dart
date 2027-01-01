import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../layout/app_metrics.dart';
import '../widgets/app_widgets.dart';

/// 6. 健康运动
class FitnessPage extends StatefulWidget {
  const FitnessPage({super.key});

  @override
  State<FitnessPage> createState() => _FitnessPageState();
}

class _FitnessPageState extends State<FitnessPage> {
  final TextEditingController _query = TextEditingController();
  String _category = '推荐';
  ExercisePage _result = MockData.searchExercises();

  @override
  void dispose() {
    _query.dispose();
    super.dispose();
  }

  void _search({int page = 1}) {
    setState(() {
      _result = MockData.searchExercises(
        query: _query.text,
        category: _category,
        page: page,
      );
    });
  }

  void _selectCategory(String category) {
    if (category == _category) return;
    setState(() => _category = category);
    _search();
  }

  void _toast(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final AppMetrics metrics = AppMetrics.of(context);
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    final double gap = metrics.sectionGap;

    return ListView(
      padding: EdgeInsets.zero,
      children: <Widget>[
        Row(
          children: <Widget>[
            Expanded(
              child: TextField(
                controller: _query,
                textInputAction: TextInputAction.search,
                onSubmitted: (_) => _search(),
                decoration: const InputDecoration(
                  hintText: '想搜的视频 / 运动',
                ),
              ),
            ),
            const SizedBox(width: 8),
            IconButton(
              onPressed: () => _search(),
              tooltip: '搜索',
              style: IconButton.styleFrom(
                backgroundColor: scheme.surfaceContainerHigh,
                foregroundColor: scheme.onSurfaceVariant,
              ),
              icon: const Icon(Icons.search),
            ),
          ],
        ),
        const SizedBox(height: 8),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: <Widget>[
              for (final String category in MockData.exerciseCategories) ...<Widget>[
                SelectableChip(
                  label: category,
                  selected: category == _category,
                  onTap: () => _selectCategory(category),
                ),
                const SizedBox(width: 8),
              ],
            ],
          ),
        ),
        SizedBox(height: gap),
        if (_result.items.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: Text(
              '没有找到相关运动，换个关键词试试',
              textAlign: TextAlign.center,
              style: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
            ),
          )
        else
          for (int i = 0; i < _result.items.length; i++) ...<Widget>[
            _ExerciseCard(
              exercise: _result.items[i],
              onFollow: () => _toast('已加入跟练：${_result.items[i].title}'),
            ),
            SizedBox(height: gap),
          ],
        Divider(height: 1, color: scheme.outlineVariant),
        const SizedBox(height: 12),
        Row(
          children: <Widget>[
            TextButton(
              onPressed: _result.page <= 1
                  ? null
                  : () => _search(page: _result.page - 1),
              child: const Text('上一页'),
            ),
            Expanded(
              child: Text(
                '${_result.page}/${_result.pages}',
                textAlign: TextAlign.center,
                style: text.labelLarge?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ),
            TextButton(
              onPressed: _result.page >= _result.pages
                  ? null
                  : () => _search(page: _result.page + 1),
              child: const Text('下一页'),
            ),
          ],
        ),
        SizedBox(height: gap),
      ],
    );
  }
}

class _ExerciseCard extends StatelessWidget {
  const _ExerciseCard({required this.exercise, required this.onFollow});

  final Exercise exercise;
  final VoidCallback onFollow;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    return OutlineCard(
      elevated: true,
      color: scheme.surfaceContainerLow,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            exercise.title,
            style: text.titleMedium?.copyWith(color: scheme.onSurface),
          ),
          const SizedBox(height: 4),
          Text(
            '${exercise.meta} · 匹配偏好：${exercise.category}',
            style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: 8),
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  exercise.note,
                  style: text.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ),
              TextButton(
                onPressed: onFollow,
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                ),
                child: const Text('跟练'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
