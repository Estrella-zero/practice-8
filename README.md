# 校园健康减脂 · campus_slim

面向大学生的校园减脂辅助 App 原型，Flutter + Material 3 实现。记录每天的摄入 / 消耗 / 花费，按个人资料推荐运动和三餐搭配，并用连续坚持天数收集勋章。

课程实践阶段：**数据全部为本地 Mock，不接真实后端**，只做界面与交互。

## 界面预览

| 登录 / 注册 | 今日详情 |
| --- | --- |
| ![登录](docs/screenshots/01-login.png) | ![今日详情](docs/screenshots/02-today.png) |

| 个人中心 | 美食能量计算 |
| --- | --- |
| ![个人中心](docs/screenshots/03-profile.png) | ![美食能量计算](docs/screenshots/04-food.png) |

| 健康运动 | 搭配推荐 |
| --- | --- |
| ![健康运动](docs/screenshots/05-fitness.png) | ![搭配推荐](docs/screenshots/06-meal.png) |

| 勋章收集 |
| --- |
| ![勋章收集](docs/screenshots/07-badges.png) |

> 截图为 Flutter Web 在 1000px 宽窗口下的运行效果，页面会按 480dp 居中收窄，不模拟手机外壳。

## 页面结构

| # | 页面 | 主要内容 |
| --- | --- | --- |
| 1 | 封面 | 「校园 / 减脂」组件拼字 + 副标题 + 开始按钮 |
| 2 | 登录 / 注册 | 昵称、手机号、验证码、切换邮箱、创建 / 游客登录 |
| 3 | 今日详情 | 今日已吃、已消耗、花费、人体自身消耗（基础代谢 + 日常活动） |
| 4 | 个人中心 | 圆形头像、等级勋章、8 项资料（空值显示「未填写」） |
| 5 | 美食能量计算 | 拍照 / 本地 / 微信图片入口、AI 分析占位、食物清单与热量、多吃少吃、搭配与进食顺序 |
| 6 | 健康运动 | 搜索栏、分类横滑、按体重 / 目标 / 偏好生成的推荐列表、分页 |
| 7 | 搭配推荐 | 早 / 午 / 晚切换、人均预算、外卖与食堂卡片、方案一 ~ 五 |
| 8 | 勋章收集 | 连续坚持天数、等级规则、已获得 / 未获得勋章网格 |

所有内容页共用同一壳层：顶部「首页 / 当前区域 / 返回 / 数据状态 / 头像 / 退出」，左侧 6 项功能导航，右侧滚动内容区。

## 设计与实现要点

- **Material 3**：每页一个种子色 `ColorScheme.fromSeed`（封面青绿、今日草绿、个人中心雾蓝、美食暖橙、运动湖青、搭配珊瑚红、勋章暖金），中性色全局统一，见 `lib/theme/app_theme.dart`。
- **手机响应式**：不设固定画布，页面铺满手机屏；宽屏（Web / 平板）由 `MaterialApp.builder` 收窄到 480dp 居中；左栏 92dp（<360dp 时 72dp），外卖 2 列、勋章 3 列，系统字体放大上限 1.3 倍。
- **只用基础组件**：Text、ElevatedButton、OutlinedButton、TextButton、IconButton、TextField、CircularProgressIndicator、LinearProgressIndicator、Flex / Expanded / Spacer、Wrap、Stack / Positioned、Container、SingleChildScrollView、ListView（children 与 separated）、GridView、Scrollbar、RefreshIndicator。
- **页面切换**：`AnimatedSwitcher` 淡入位移，左栏 / 顶部按钮 / 返回栈统一走 `AppController`，退出直接回登录页。
- **零第三方依赖**：`pubspec.yaml` 仅 Flutter SDK，Mock 数据集中在 `lib/data/mock_data.dart`。

## 目录结构

```
lib/
├── main.dart                 入口与 MaterialApp
├── app/
│   ├── app_controller.dart   当前页面、返回栈、导航
│   └── app_shell.dart        顶栏 + 左栏 + 内容区壳层
├── layout/app_metrics.dart   响应式尺寸与断点
├── theme/app_theme.dart      M3 主题与各页种子色
├── data/mock_data.dart       本地占位数据
├── widgets/app_widgets.dart  公共小组件
└── screens/                  8 个页面
```

## 运行

```bash
flutter pub get
flutter run -d chrome     # 或 -d windows / 真机
```

## 测试

```bash
flutter test
```

覆盖 320×568、375×812、390×844、812×375、768×1024、1024×768 六种尺寸下 8 屏不溢出，以及 1.3 倍系统字体场景。
