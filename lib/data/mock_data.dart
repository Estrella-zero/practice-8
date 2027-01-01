import 'dart:math' as math;

/// 原型 / mock_server.py 里的演示数据，本地内置，真机离线也能跑。

class TodayStats {
  const TodayStats({
    required this.eaten,
    required this.burned,
    required this.spent,
    required this.basal,
  });

  final int eaten;
  final int burned;
  final int spent;
  final int basal;
}

class BadgeLevel {
  const BadgeLevel({required this.name, required this.tier});

  final String name;
  final int tier;
}

class BadgeCell {
  const BadgeCell({required this.title, required this.earned});

  final String title;

  /// true 已获得，false 未获得，null 待扩展。
  final bool? earned;
}

class BadgeBoard {
  const BadgeBoard({
    required this.streak,
    required this.levels,
    required this.grid,
  });

  final int streak;
  final List<BadgeLevel> levels;
  final List<BadgeCell> grid;
}

class FoodItem {
  const FoodItem({required this.name, required this.kcal});

  final String name;
  final int kcal;
}

class FoodAnalysis {
  const FoodAnalysis({
    required this.foods,
    required this.more,
    required this.less,
    required this.pairing,
    required this.order,
  });

  final List<FoodItem> foods;
  final List<String> more;
  final List<String> less;
  final String pairing;
  final List<String> order;

  int get totalKcal => foods.fold(0, (int sum, FoodItem f) => sum + f.kcal);
}

class Exercise {
  const Exercise({
    required this.title,
    required this.category,
    required this.meta,
    required this.note,
    required this.kcal,
  });

  final String title;
  final String category;
  final String meta;
  final String note;
  final int kcal;
}

class ExercisePage {
  const ExercisePage({
    required this.page,
    required this.pages,
    required this.total,
    required this.items,
  });

  final int page;
  final int pages;
  final int total;
  final List<Exercise> items;
}

class TakeoutItem {
  const TakeoutItem({
    required this.name,
    required this.price,
    required this.kcal,
    required this.tag,
  });

  final String name;
  final int price;
  final int kcal;
  final String tag;
}

class CanteenItem {
  const CanteenItem({
    required this.name,
    required this.price,
    required this.kcal,
    required this.place,
  });

  final String name;
  final int price;
  final int kcal;
  final String place;
}

class MealPlan {
  const MealPlan({required this.no, required this.text});

  final String no;
  final String text;
}

class MealBundle {
  const MealBundle({
    required this.takeout,
    required this.canteen,
    required this.plans,
  });

  final List<TakeoutItem> takeout;
  final List<CanteenItem> canteen;
  final List<MealPlan> plans;
}

enum MealSlot {
  breakfast('早', 'breakfast'),
  lunch('午', 'lunch'),
  dinner('晚', 'dinner');

  const MealSlot(this.label, this.id);

  final String label;
  final String id;
}

abstract final class MockData {
  static const TodayStats today = TodayStats(
    eaten: 1280,
    burned: 360,
    spent: 42,
    basal: 1650,
  );

  static const String defaultNickname = '李同学';
  static const String defaultPhone = '138****0000';
  static const String height = '163 cm';
  static const String weight = '62 kg';
  static const String goal = '减 5 斤 / 练出线条';
  static const List<String> diet = <String>['牛肉', '鸡肉', '酸甜', '麻辣'];
  static const List<String> sport = <String>['跑步', '跳操', '跳绳'];

  static const BadgeBoard badges = BadgeBoard(
    streak: 12,
    levels: <BadgeLevel>[
      BadgeLevel(name: '坚持 5 日', tier: 1),
      BadgeLevel(name: '坚持 10 日', tier: 2),
      BadgeLevel(name: '坚持 20 日', tier: 3),
    ],
    grid: <BadgeCell>[
      BadgeCell(title: '入门·1 天', earned: true),
      BadgeCell(title: '坚持·5 天', earned: true),
      BadgeCell(title: '坚持·10 天', earned: true),
      BadgeCell(title: '坚持·20 天', earned: false),
      BadgeCell(title: '自律·30 天', earned: false),
      BadgeCell(title: '成就·早起', earned: true),
      BadgeCell(title: '成就·万步', earned: false),
      BadgeCell(title: '成就·连续记录', earned: false),
      BadgeCell(title: '更多成就', earned: null),
    ],
  );

  static const FoodAnalysis analysis = FoodAnalysis(
    foods: <FoodItem>[
      FoodItem(name: '香煎鸡胸肉配西兰花藜麦沙拉（食堂二层）', kcal: 320),
      FoodItem(name: '杂粮饭（小份）', kcal: 150),
      FoodItem(name: '无糖豆浆（中杯）', kcal: 80),
    ],
    more: <String>['鸡胸肉', '西兰花', '粗粮'],
    less: <String>['炸鸡', '奶茶', '蛋糕'],
    pairing: '鸡胸肉 + 杂粮饭 + 西兰花，另加一份无糖豆浆；总量控制在 550 卡内。',
    order: <String>[
      '① 先吃蔬菜（西兰花）',
      '② 再吃蛋白质（鸡胸肉）',
      '③ 最后吃主食（杂粮饭）',
      '④ 饮品放在餐前或餐后',
    ],
  );

  static const List<Exercise> exercises = <Exercise>[
    Exercise(
      title: '跳绳入门 10 分钟',
      category: '跳绳',
      meta: '低冲击 · 约 120 卡',
      note: '目标：减 5 斤 / 练出线条',
      kcal: 120,
    ),
    Exercise(
      title: '宿舍减脂操 15 分钟',
      category: '减脂操',
      meta: '无器械 · 约 160 卡',
      note: '体重 62kg · 中低强度',
      kcal: 160,
    ),
    Exercise(
      title: '校园夜跑 20 分钟',
      category: '夜跑',
      meta: '操场 4 圈 · 约 200 卡',
      note: '根据身体状态：可正常强度',
      kcal: 200,
    ),
    Exercise(
      title: '晨间瑜伽拉伸 12 分钟',
      category: '瑜伽',
      meta: '低强度 · 约 60 卡',
      note: '适合空腹晨练',
      kcal: 60,
    ),
    Exercise(
      title: '宿舍燃脂舞蹈 18 分钟',
      category: '跳舞',
      meta: '趣味跟练 · 约 170 卡',
      note: '匹配偏好：跳操',
      kcal: 170,
    ),
    Exercise(
      title: '跳绳间歇 8 分钟',
      category: '跳绳',
      meta: '高强度 · 约 110 卡',
      note: '心率上限 160',
      kcal: 110,
    ),
    Exercise(
      title: '午间肩颈舒缓 6 分钟',
      category: '瑜伽',
      meta: '久坐修复 · 约 25 卡',
      note: '课间可做',
      kcal: 25,
    ),
    Exercise(
      title: '操场快走 30 分钟',
      category: '夜跑',
      meta: '约 150 卡',
      note: '配速 6km/h',
      kcal: 150,
    ),
    Exercise(
      title: '减脂操进阶 20 分钟',
      category: '减脂操',
      meta: '约 230 卡',
      note: '需要一定基础',
      kcal: 230,
    ),
  ];

  static const List<String> exerciseCategories = <String>[
    '推荐',
    '瑜伽',
    '跳舞',
    '减脂操',
    '跳绳',
    '夜跑',
  ];

  static const Map<MealSlot, MealBundle> meals = <MealSlot, MealBundle>{
    MealSlot.breakfast: MealBundle(
      takeout: <TakeoutItem>[
        TakeoutItem(name: '全麦鸡蛋三明治', price: 12, kcal: 320, tag: '外卖 · 高蛋白'),
        TakeoutItem(name: '无糖豆浆 + 玉米', price: 8, kcal: 240, tag: '外卖 · 轻负担'),
        TakeoutItem(name: '鸡胸肉卷饼', price: 15, kcal: 380, tag: '外卖 · 饱腹'),
        TakeoutItem(name: '希腊酸奶水果杯', price: 15, kcal: 210, tag: '外卖 · 加餐'),
      ],
      canteen: <CanteenItem>[
        CanteenItem(name: '杂粮粥 + 水煮蛋', price: 5, kcal: 260, place: '食堂一层早餐窗口'),
        CanteenItem(name: '菜包 + 豆浆', price: 5, kcal: 300, place: '食堂一层'),
        CanteenItem(name: '南瓜粥 + 鸡蛋饼', price: 7, kcal: 340, place: '食堂二层'),
      ],
      plans: <MealPlan>[
        MealPlan(no: '方案一', text: '全麦三明治 + 无糖豆浆 · 约 400 卡'),
        MealPlan(no: '方案二', text: '杂粮粥 + 水煮蛋 + 玉米 · 约 380 卡'),
        MealPlan(no: '方案三', text: '菜包 + 豆浆 + 苹果 · 约 420 卡'),
        MealPlan(no: '方案四', text: '南瓜粥 + 鸡蛋饼 · 约 340 卡'),
        MealPlan(no: '方案五', text: '酸奶水果杯 + 全麦面包 · 约 330 卡'),
      ],
    ),
    MealSlot.lunch: MealBundle(
      takeout: <TakeoutItem>[
        TakeoutItem(name: '鸡胸肉沙拉碗', price: 22, kcal: 350, tag: '外卖 · 高蛋白'),
        TakeoutItem(name: '牛肉糙米饭', price: 26, kcal: 520, tag: '外卖 · 少油'),
        TakeoutItem(name: '全麦鸡肉卷', price: 18, kcal: 380, tag: '外卖 · 轻负担'),
        TakeoutItem(name: '番茄鸡蛋荞麦面', price: 20, kcal: 460, tag: '外卖 · 温热'),
      ],
      canteen: <CanteenItem>[
        CanteenItem(name: '一荤一素套餐（鸡腿 + 西兰花）', price: 12, kcal: 480, place: '食堂一层'),
        CanteenItem(name: '牛肉面（小份）', price: 13, kcal: 560, place: '食堂二层'),
        CanteenItem(name: '杂粮饭 + 水煮蛋 + 豆浆', price: 9, kcal: 420, place: '食堂轻食窗口'),
      ],
      plans: <MealPlan>[
        MealPlan(no: '方案一', text: '鸡胸肉沙拉碗 + 无糖豆浆 · 约 430 卡'),
        MealPlan(no: '方案二', text: '一荤一素套餐 + 杂粮饭 · 约 560 卡'),
        MealPlan(no: '方案三', text: '牛肉面（小份）+ 青菜 · 约 610 卡'),
        MealPlan(no: '方案四', text: '全麦鸡肉卷 + 水果杯 · 约 500 卡'),
        MealPlan(no: '方案五', text: '杂粮饭 + 水煮蛋 + 豆浆 · 约 420 卡'),
      ],
    ),
    MealSlot.dinner: MealBundle(
      takeout: <TakeoutItem>[
        TakeoutItem(name: '轻食鸡胸肉卷', price: 19, kcal: 360, tag: '外卖 · 低油'),
        TakeoutItem(name: '牛肉蔬菜汤饭', price: 23, kcal: 430, tag: '外卖 · 温热'),
        TakeoutItem(name: '虾仁蔬菜沙拉', price: 25, kcal: 290, tag: '外卖 · 高蛋白'),
        TakeoutItem(name: '无糖酸奶 + 坚果', price: 12, kcal: 230, tag: '外卖 · 加餐'),
      ],
      canteen: <CanteenItem>[
        CanteenItem(name: '清蒸鱼 + 时蔬', price: 14, kcal: 380, place: '食堂二层'),
        CanteenItem(name: '砂锅豆腐 + 杂粮饭', price: 11, kcal: 420, place: '食堂一层'),
        CanteenItem(name: '鸡丝荞麦面', price: 10, kcal: 400, place: '食堂轻食窗口'),
      ],
      plans: <MealPlan>[
        MealPlan(no: '方案一', text: '清蒸鱼 + 时蔬 + 半份杂粮饭 · 约 450 卡'),
        MealPlan(no: '方案二', text: '轻食鸡胸肉卷 + 豆浆 · 约 420 卡'),
        MealPlan(no: '方案三', text: '砂锅豆腐 + 杂粮饭 · 约 420 卡'),
        MealPlan(no: '方案四', text: '鸡丝荞麦面 + 青菜 · 约 440 卡'),
        MealPlan(no: '方案五', text: '虾仁沙拉 + 酸奶 · 约 380 卡'),
      ],
    ),
  };

  /// 与 mock_server.filter_exercises 一致：按分类 / 关键词过滤后每页 3 条。
  static ExercisePage searchExercises({
    String query = '',
    String category = '推荐',
    int page = 1,
    int size = 3,
  }) {
    final String q = query.trim();
    final List<Exercise> all = exercises.where((Exercise e) {
      final bool catOk = category.isEmpty || category == '推荐' || e.category == category;
      final bool qOk = q.isEmpty ||
          e.title.contains(q) ||
          e.category.contains(q) ||
          e.meta.contains(q);
      return catOk && qOk;
    }).toList();

    final int pages = math.max(1, (all.length / size).ceil());
    final int safePage = page.clamp(1, pages);
    final int start = (safePage - 1) * size;
    final int end = math.min(start + size, all.length);
    return ExercisePage(
      page: safePage,
      pages: pages,
      total: all.length,
      items: all.sublist(math.min(start, all.length), end),
    );
  }

  /// 与 mock_server.filter_meals 一致：按预算过滤，全超预算时退回最便宜的两条。
  static MealBundle mealsFor(MealSlot slot, int budget) {
    final MealBundle data = meals[slot]!;
    final List<TakeoutItem> takeout =
        data.takeout.where((TakeoutItem t) => t.price <= budget).toList();
    final List<CanteenItem> canteen =
        data.canteen.where((CanteenItem c) => c.price <= budget).toList();

    return MealBundle(
      takeout: takeout.isNotEmpty
          ? takeout
          : (data.takeout.toList()
                ..sort((TakeoutItem a, TakeoutItem b) => a.price.compareTo(b.price)))
              .take(2)
              .toList(),
      canteen: canteen.isNotEmpty
          ? canteen
          : (data.canteen.toList()
                ..sort((CanteenItem a, CanteenItem b) => a.price.compareTo(b.price)))
              .take(2)
              .toList(),
      plans: data.plans,
    );
  }
}
