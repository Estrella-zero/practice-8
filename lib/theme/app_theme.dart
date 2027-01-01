import 'package:flutter/material.dart';

/// 模块色调：每个页面有自己的主色种子，但共用同一套 Material 3 tonal palette
/// 算法（ColorScheme.fromSeed）与同一组中性色（surface / outline / onSurface），
/// 所以配色轻快、有层次，又整体协调统一。
enum ModuleTone {
  brand(Color(0xFF0E7C6B)), // 封面 / 登录：清透青绿
  today(Color(0xFF2E8B57)), // 今日详情：清爽草绿
  profile(Color(0xFF4A66C9)), // 个人中心：雾霾蓝
  food(Color(0xFFD97706)), // 美食能量：暖橙
  fitness(Color(0xFF0E8CA8)), // 健康运动：湖水青
  meal(Color(0xFFD1465B)), // 搭配推荐：珊瑚红
  badges(Color(0xFFA87F0F)); // 勋章收集：暖金

  const ModuleTone(this.seed);

  final Color seed;
}

/// 全 App 共享的中性色，不随模块变色，保证 8 个页面看起来是同一个 App。
abstract final class AppNeutrals {
  static const Color surface = Color(0xFFFBFBFD);
  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color surfaceContainerLow = Color(0xFFF5F6FA);
  static const Color surfaceContainer = Color(0xFFEFF1F6);
  static const Color surfaceContainerHigh = Color(0xFFE8EAF0);
  static const Color surfaceContainerHighest = Color(0xFFE1E4EA);
  static const Color onSurface = Color(0xFF191C20);
  static const Color onSurfaceVariant = Color(0xFF43474E);
  static const Color outline = Color(0xFF73777F);
  static const Color outlineVariant = Color(0xFFC3C7CF);
}

abstract final class AppTheme {
  static const double cardRadius = 12;
  static const double fieldRadius = 4;
  static const double chipRadius = 8;

  /// M3 默认 Typography（Roboto 标尺），中文按平台字体回退。
  static const List<String> fontFallback = <String>[
    'Microsoft YaHei',
    'PingFang SC',
    'Noto Sans CJK SC',
    'Segoe UI',
  ];

  static ColorScheme schemeFor(ModuleTone tone) {
    final base = ColorScheme.fromSeed(
      seedColor: tone.seed,
      brightness: Brightness.light,
    );
    return base.copyWith(
      surface: AppNeutrals.surface,
      surfaceContainerLowest: AppNeutrals.surfaceContainerLowest,
      surfaceContainerLow: AppNeutrals.surfaceContainerLow,
      surfaceContainer: AppNeutrals.surfaceContainer,
      surfaceContainerHigh: AppNeutrals.surfaceContainerHigh,
      surfaceContainerHighest: AppNeutrals.surfaceContainerHighest,
      onSurface: AppNeutrals.onSurface,
      onSurfaceVariant: AppNeutrals.onSurfaceVariant,
      outline: AppNeutrals.outline,
      outlineVariant: AppNeutrals.outlineVariant,
    );
  }

  static ThemeData themeFor(ModuleTone tone) {
    final ColorScheme scheme = schemeFor(tone);
    final TextTheme textTheme = Typography.material2021().black;

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      textTheme: textTheme,
      fontFamilyFallback: fontFallback,
      scaffoldBackgroundColor: scheme.surfaceContainerLow,
      canvasColor: scheme.surface,
      splashFactory: InkSparkle.splashFactory,
      dividerTheme: DividerThemeData(
        thickness: 1,
        space: 1,
        color: scheme.outlineVariant,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(40),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
          shape: const StadiumBorder(),
          textStyle: textTheme.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size.fromHeight(40),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
          shape: const StadiumBorder(),
          side: BorderSide(color: scheme.outline),
          foregroundColor: scheme.primary,
          textStyle: textTheme.labelLarge,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: const Size(0, 40),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          shape: const StadiumBorder(),
          foregroundColor: scheme.primary,
          textStyle: textTheme.labelLarge,
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          minimumSize: const Size(48, 48),
          shape: const CircleBorder(),
          foregroundColor: scheme.onSurfaceVariant,
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        color: scheme.surfaceContainerLow,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(cardRadius),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: scheme.surface,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        hintStyle: textTheme.bodyLarge?.copyWith(color: scheme.outline),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(fieldRadius),
          borderSide: BorderSide(color: scheme.outline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(fieldRadius),
          borderSide: BorderSide(color: scheme.outline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(fieldRadius),
          borderSide: BorderSide(color: scheme.primary, width: 2),
        ),
        labelStyle: textTheme.bodyMedium?.copyWith(
          color: scheme.onSurfaceVariant,
        ),
      ),
      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(chipRadius),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        side: BorderSide(color: scheme.outline),
        backgroundColor: Colors.transparent,
        selectedColor: scheme.secondaryContainer,
        labelStyle: textTheme.labelLarge?.copyWith(
          color: scheme.onSurfaceVariant,
        ),
        showCheckmark: false,
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: scheme.primary,
        linearTrackColor: scheme.surfaceContainerHighest,
        circularTrackColor: scheme.outlineVariant,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: scheme.inverseSurface,
        contentTextStyle: textTheme.bodyMedium?.copyWith(
          color: scheme.onInverseSurface,
        ),
      ),
    );
  }
}
