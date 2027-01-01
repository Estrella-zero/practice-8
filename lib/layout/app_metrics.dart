import 'dart:math' as math;

import 'package:flutter/material.dart';

/// 屏宽分档：手机小屏 / 手机常规 / 大屏手机-小平板 / 平板。
enum LayoutTier { compact, regular, wide, tablet }

/// 一次构建内所有响应式数值的唯一来源。
///
/// 只读取 [MediaQuery]，不持有状态；横竖屏切换、安全区变化都会触发重建。
@immutable
class AppMetrics {
  const AppMetrics({
    required this.size,
    required this.safePadding,
    required this.viewInsets,
    required this.orientation,
  });

  factory AppMetrics.of(BuildContext context) {
    final MediaQueryData mq = MediaQuery.of(context);
    return AppMetrics(
      size: mq.size,
      safePadding: mq.padding,
      viewInsets: mq.viewInsets,
      orientation: mq.orientation,
    );
  }

  final Size size;

  /// 刘海 / 状态栏 / 底部手势条，由 [SafeArea] 之外单独读取。
  final EdgeInsets safePadding;
  final EdgeInsets viewInsets;
  final Orientation orientation;

  /// 手机响应式是唯一目标：宽屏（平板 / 桌面浏览器）按 480dp 居中收窄，
  /// 不再展开成平板布局，视觉与 HTML 原型一致。
  static const double maxPhoneWidth = 480;

  double get width => math.min(size.width, maxPhoneWidth);
  double get height => size.height;

  LayoutTier get tier {
    if (width >= 360) return LayoutTier.regular;
    return LayoutTier.compact;
  }

  bool get isCompact => tier == LayoutTier.compact;
  bool get isWide => tier == LayoutTier.wide || tier == LayoutTier.tablet;
  bool get isLandscape => orientation == Orientation.landscape;

  /// 纵向空间紧张的设备：横屏手机、iPhone SE 一类小屏。
  bool get isShort => height < 640 || (isLandscape && height < 500);

  /// 左栏宽度。原型 92dp（375 = 92 + 283），小屏压到 72 只留图标，
  /// 平板加宽并改成「图标 + 文字」横排。
  double get railWidth => switch (tier) {
    LayoutTier.compact => 72,
    LayoutTier.regular => 92,
    LayoutTier.wide => 168,
    LayoutTier.tablet => 184,
  };

  bool get railShowsLabel => !isCompact;
  bool get railIsExtended => isWide;

  /// 页面内边距（原型 detail 为 12）。
  double get pagePadding => switch (tier) {
    LayoutTier.compact => 10,
    LayoutTier.regular => 12,
    LayoutTier.wide => 20,
    LayoutTier.tablet => 24,
  };

  /// 内容最大宽度：外层已按 480 收窄，这里不再二次限制。
  double get contentMaxWidth => double.infinity;

  double get sectionGap => isShort ? 8 : 12;
  double get cardPadding => isShort ? 12 : 16;

  /// 今日详情里的数字字号（原型 40dp）。
  double get bigNumberSize => isShort || isCompact ? 30 : 40;
  double get mediumNumberSize => isShort ? 26 : 32;
  double get heroTitleSize => isShort ? 30 : (isCompact ? 32 : 36);
  double get pageTitleSize => isShort ? 24 : 28;

  /// 今日详情的「已消耗 / 花费 / 自身消耗」是否并排三列。
  bool get statsInOneRow => width >= 700;

  int get mealColumns => switch (tier) {
    LayoutTier.tablet => 3,
    LayoutTier.wide => 3,
    LayoutTier.compact => 2,
    LayoutTier.regular => 2,
  };

  int get badgeColumns => switch (tier) {
    LayoutTier.tablet => 5,
    LayoutTier.wide => 4,
    LayoutTier.regular => 3,
    LayoutTier.compact => 3,
  };

  /// 顶栏：小屏不重复展示「首页」（左栏已经承担导航）。
  bool get topbarShowsHome => !isCompact;
  bool get topbarShowsStatus => width >= 480;

  /// 输入框最小高度：矮屏时压缩一点，保证不出现滚动都看不全的情况。
  double get fieldMinHeight => isShort ? 48 : 56;

  /// 键盘弹起后仍可滚动的可视高度。
  double get usableHeight =>
      math.max(0, height - safePadding.vertical - viewInsets.bottom);
}
