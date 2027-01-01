import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// 三个顶层页面：封面、登录、带壳内容页。
enum AppPage { cover, login, shell }

/// 壳层内的 6 个内容区，标签与原型左栏一致。
enum AppSection {
  today('今日详情', Icons.today_outlined, Icons.today, ModuleTone.today),
  profile(
    '个人中心',
    Icons.person_outline,
    Icons.person,
    ModuleTone.profile,
  ),
  food(
    '美食能量计算',
    Icons.restaurant_outlined,
    Icons.restaurant,
    ModuleTone.food,
  ),
  fitness(
    '健康运动',
    Icons.directions_run_outlined,
    Icons.directions_run,
    ModuleTone.fitness,
  ),
  meal('搭配推荐', Icons.rice_bowl_outlined, Icons.rice_bowl, ModuleTone.meal),
  badges(
    '勋章收集',
    Icons.workspace_premium_outlined,
    Icons.workspace_premium,
    ModuleTone.badges,
  );

  const AppSection(this.label, this.icon, this.selectedIcon, this.tone);

  final String label;
  final IconData icon;
  final IconData selectedIcon;
  final ModuleTone tone;
}

/// 原型的 navStack + 登录态，全部收敛在这里。
class AppController extends ChangeNotifier {
  AppPage _page = AppPage.cover;
  AppSection _section = AppSection.today;
  final List<AppSection> _history = <AppSection>[];

  AppPage get page => _page;
  AppSection get section => _section;
  bool get canGoBack => _history.isNotEmpty;

  String nickname = '李同学';
  String phone = '138****0000';
  String email = '';
  bool guest = false;

  void openLogin() {
    _page = AppPage.login;
    notifyListeners();
  }

  void login({String? nickname, bool asGuest = false}) {
    guest = asGuest;
    if (!asGuest && nickname != null && nickname.trim().isNotEmpty) {
      this.nickname = nickname.trim();
    }
    _page = AppPage.shell;
    _section = AppSection.today;
    _history.clear();
    notifyListeners();
  }

  void showSection(AppSection next) {
    if (_page == AppPage.shell && next == _section) return;
    if (_page == AppPage.shell) {
      _history.add(_section);
    }
    _page = AppPage.shell;
    _section = next;
    notifyListeners();
  }

  /// 顶栏「返回」：回上一页，栈空时回今日详情。
  void back() {
    if (_history.isNotEmpty) {
      _section = _history.removeLast();
    } else {
      _section = AppSection.today;
    }
    notifyListeners();
  }

  /// 顶栏「退出」：清空栈回登录页。
  void logout() {
    _history.clear();
    _page = AppPage.login;
    _section = AppSection.today;
    notifyListeners();
  }

  /// 系统返回键。返回 true 表示已消费，false 交给系统（退出 App）。
  bool handleSystemBack() {
    switch (_page) {
      case AppPage.cover:
        return false;
      case AppPage.login:
        _page = AppPage.cover;
        notifyListeners();
        return true;
      case AppPage.shell:
        if (_history.isNotEmpty) {
          back();
          return true;
        }
        if (_section != AppSection.today) {
          _section = AppSection.today;
          notifyListeners();
          return true;
        }
        return false;
    }
  }
}

/// 向下传递 [AppController]，页面里用 `AppScope.of(context)` 取。
class AppScope extends InheritedNotifier<AppController> {
  const AppScope({
    super.key,
    required AppController controller,
    required super.child,
  }) : super(notifier: controller);

  static AppController of(BuildContext context) {
    final AppScope? scope = context
        .dependOnInheritedWidgetOfExactType<AppScope>();
    assert(scope != null, 'AppScope 未挂载');
    return scope!.notifier!;
  }
}
