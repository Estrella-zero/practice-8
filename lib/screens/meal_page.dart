import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/mock_data.dart';
import '../layout/app_metrics.dart';
import '../widgets/app_widgets.dart';

/// 7. 搭配推荐
class MealPage extends StatefulWidget {
  const MealPage({super.key});

  @override
  State<MealPage> createState() => _MealPageState();
}

class _MealPageState extends State<MealPage> {
  final TextEditingController _budget = TextEditingController(text: '20');
  final TextEditingController _want = TextEditingController();

  MealSlot _slot = MealSlot.breakfast;
  late MealBundle _bundle = MockData.mealsFor(_slot, 20);

  @override
  void dispose() {
    _budget.dispose();
    _want.dispose();
    super.dispose();
  }

  int get _budgetValue {
    final int? parsed = int.tryParse(_budget.text.trim());
    if (parsed == null || parsed <= 0) return 20;
    return parsed;
  }

  void _reload() {
    setState(() => _bundle = MockData.mealsFor(_slot, _budgetValue));
  }

  void _selectSlot(MealSlot slot) {
    if (slot == _slot) return;
    setState(() => _slot = slot);
    _reload();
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
        OutlineCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text('搭配推荐', style: text.titleMedium),
              const SizedBox(height: 8),
              Container(
                height: 48,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: scheme.surface,
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(color: scheme.outline),
                ),
                child: Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        '米饭如何搭配 / 外卖',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: text.bodyLarge?.copyWith(
                          color: scheme.onSurface,
                        ),
                      ),
                    ),
                    Icon(
                      Icons.expand_more,
                      size: 24,
                      color: scheme.onSurfaceVariant,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: gap),
        Row(
          children: <Widget>[
            Text(
              '今日想吃：',
              style: text.labelLarge?.copyWith(color: scheme.onSurface),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: TextField(
                controller: _want,
                style: text.bodyMedium,
                decoration: const InputDecoration(
                  hintText: '南瓜 / 玉米 / 米粉 …',
                  isDense: true,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: <Widget>[
            for (final MealSlot slot in MealSlot.values) ...<Widget>[
              Expanded(child: _SegmentButton(
                label: slot.label,
                selected: slot == _slot,
                onTap: () => _selectSlot(slot),
              )),
              const SizedBox(width: 4),
            ],
            SizedBox(
              width: metrics.isCompact ? 72 : 88,
              child: TextField(
                controller: _budget,
                keyboardType: TextInputType.number,
                textAlign: TextAlign.center,
                inputFormatters: <TextInputFormatter>[
                  FilteringTextInputFormatter.digitsOnly,
                ],
                onChanged: (_) => _reload(),
                style: text.bodyMedium,
                decoration: const InputDecoration(
                  hintText: '预算',
                  isDense: true,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 12,
                  ),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: gap),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _bundle.takeout.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: metrics.mealColumns,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            // 卡片高度随系统字体缩放，避免小屏挤压、大屏留白过多。
            mainAxisExtent:
                32 + 64 * MediaQuery.textScalerOf(context).scale(1),
          ),
          itemBuilder: (BuildContext context, int index) {
            return _TakeoutCard(item: _bundle.takeout[index]);
          },
        ),
        SizedBox(height: gap),
        OutlineCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text('食堂可买', style: text.titleSmall),
              const SizedBox(height: 8),
              for (final CanteenItem item in _bundle.canteen)
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Text.rich(
                    TextSpan(
                      children: <InlineSpan>[
                        TextSpan(
                          text: item.name,
                          style: text.bodyMedium?.copyWith(
                            color: scheme.onSurface,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        TextSpan(
                          text: ' · ¥${item.price} · ${item.kcal} 卡 · ${item.place}',
                          style: text.bodySmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
        SizedBox(height: gap),
        OutlineCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text('方案一 ~ 方案五', style: text.titleSmall),
              const SizedBox(height: 8),
              for (final MealPlan plan in _bundle.plans)
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Text.rich(
                    TextSpan(
                      children: <InlineSpan>[
                        TextSpan(
                          text: plan.no,
                          style: text.bodyMedium?.copyWith(
                            color: scheme.onSurface,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        TextSpan(
                          text: '　${plan.text}',
                          style: text.bodyMedium?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
        SizedBox(height: gap),
      ],
    );
  }
}

class _SegmentButton extends StatelessWidget {
  const _SegmentButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    return SizedBox(
      height: 40,
      child: Material(
        color: selected ? scheme.primary : Colors.transparent,
        shape: StadiumBorder(
          side: BorderSide(
            color: selected ? Colors.transparent : scheme.outline,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Center(
            child: Text(
              label,
              style: text.labelLarge?.copyWith(
                color: selected ? scheme.onPrimary : scheme.onSurfaceVariant,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TakeoutCard extends StatelessWidget {
  const _TakeoutCard({required this.item});

  final TakeoutItem item;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    final TextTheme text = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            item.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: text.titleSmall?.copyWith(color: scheme.onSurface),
          ),
          const SizedBox(height: 4),
          Text(
            '¥${item.price} · ${item.kcal} 卡',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: text.labelLarge?.copyWith(color: scheme.primary),
          ),
          const SizedBox(height: 4),
          Text(
            item.tag,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}
