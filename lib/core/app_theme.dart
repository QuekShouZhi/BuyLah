import 'package:material_ui/material_ui.dart';

enum AppLanguage { en, zh, ms }

enum AppCurrency { myr, sgd }

/// Design tokens from CLAUDE.md (section 4).
class AppTheme {
  AppTheme._();

  // Brand: Emerald -> Teal
  static const Color emerald50 = Color(0xFFECFDF5);
  static const Color emerald100 = Color(0xFFD1FAE5);
  static const Color emerald200 = Color(0xFFA7F3D0);
  static const Color emerald500 = Color(0xFF10B981);
  static const Color emerald600 = Color(0xFF059669);
  static const Color emerald700 = Color(0xFF047857);
  static const Color teal600 = Color(0xFF0D9488);
  static const Color teal800 = Color(0xFF115E59);

  // Accents
  static const Color amber500 = Color(0xFFF59E0B); // reminders / voice
  static const Color sky600 = Color(0xFF0284C7); // manual cash / no receipt

  // Surfaces & text
  static const Color background = Color(0xFFF7F9F8);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF0F172A);
  static const Color textSecondary = Color(0xFF64748B);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: emerald600,
        primary: emerald600,
        surface: surface,
      ),
      scaffoldBackgroundColor: background,
      cardTheme: CardThemeData(
        color: surface,
        elevation: 2,
        margin: EdgeInsets.zero,
        shadowColor: Colors.black.withValues(alpha: 0.06),
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
    );
  }
}

/// Trilingual UI strings (EN / ZH / MS).
class AppStrings {
  AppStrings._();

  static String t(AppLanguage lang, String key) {
    final entry = _values[key];
    if (entry == null) return key;
    return entry[lang] ?? entry[AppLanguage.en] ?? key;
  }

  static const Map<String, Map<AppLanguage, String>> _values = {
    'greeting': {
      AppLanguage.en: 'Hello! 👋',
      AppLanguage.zh: '你好！👋',
      AppLanguage.ms: 'Selamat datang! 👋',
    },
    'navHome': {AppLanguage.en: 'Home', AppLanguage.zh: '首页', AppLanguage.ms: 'Utama'},
    'navNotes': {AppLanguage.en: 'Buy List', AppLanguage.zh: '清单', AppLanguage.ms: 'Senarai'},
    'navCategories': {AppLanguage.en: 'Categories', AppLanguage.zh: '分类', AppLanguage.ms: 'Kategori'},
    'navAskAi': {AppLanguage.en: 'Ask AI', AppLanguage.zh: 'AI 助手', AppLanguage.ms: 'Tanya AI'},
    'monthlySpending': {
      AppLanguage.en: 'MONTHLY SPENDING',
      AppLanguage.zh: '本月支出',
      AppLanguage.ms: 'PERBELANJAAN BULANAN',
    },
    'budget': {AppLanguage.en: 'budget', AppLanguage.zh: '预算', AppLanguage.ms: 'bajet'},
    'leftThisMonth': {
      AppLanguage.en: 'left this month',
      AppLanguage.zh: '本月剩余',
      AppLanguage.ms: 'baki bulan ini',
    },
    'onTrack': {AppLanguage.en: 'On track', AppLanguage.zh: '进度正常', AppLanguage.ms: 'Dalam bajet'},
    'spendingBreakdown': {
      AppLanguage.en: 'Spending Breakdown',
      AppLanguage.zh: '支出分析',
      AppLanguage.ms: 'Pecahan Perbelanjaan',
    },
    'tapChartHint': {
      AppLanguage.en: 'Tap chart to filter by category',
      AppLanguage.zh: '点击图表按类别筛选',
      AppLanguage.ms: 'Ketik carta untuk tapis kategori',
    },
    'chartCategory': {AppLanguage.en: 'Category', AppLanguage.zh: '类别', AppLanguage.ms: 'Kategori'},
    'chartTrend': {AppLanguage.en: '6-Month', AppLanguage.zh: '6个月', AppLanguage.ms: '6 Bulan'},
    'allCategories': {
      AppLanguage.en: 'All Categories',
      AppLanguage.zh: '全部类别',
      AppLanguage.ms: 'Semua Kategori',
    },
    'scanReceipt': {AppLanguage.en: 'Scan Receipt', AppLanguage.zh: '扫描收据', AppLanguage.ms: 'Imbas Resit'},
    'autoLog': {AppLanguage.en: 'Auto-log items', AppLanguage.zh: '自动记录', AppLanguage.ms: 'Log automatik'},
    'manualCash': {AppLanguage.en: 'Manual Cash', AppLanguage.zh: '现金记账', AppLanguage.ms: 'Tunai Manual'},
    'noReceipt': {AppLanguage.en: 'No receipt', AppLanguage.zh: '没有收据', AppLanguage.ms: 'Tiada resit'},
    'whatIsThis': {AppLanguage.en: 'What is this?', AppLanguage.zh: '这是什么？', AppLanguage.ms: 'Apa ini?'},
    'cameraVoice': {
      AppLanguage.en: 'Camera or voice',
      AppLanguage.zh: '拍照或语音',
      AppLanguage.ms: 'Kamera atau suara',
    },
    'recentPurchases': {
      AppLanguage.en: 'Recent Purchases',
      AppLanguage.zh: '最近购物',
      AppLanguage.ms: 'Pembelian Terkini',
    },
    'showAll': {AppLanguage.en: 'Show all', AppLanguage.zh: '显示全部', AppLanguage.ms: 'Papar semua'},
    'groceryCategories': {
      AppLanguage.en: 'Grocery Categories',
      AppLanguage.zh: '杂货分类',
      AppLanguage.ms: 'Kategori Barangan',
    },
    'autoSortedSub': {
      AppLanguage.en: 'Auto-sorted from your receipts',
      AppLanguage.zh: '根据收据自动分类',
      AppLanguage.ms: 'Disusun automatik daripada resit anda',
    },
    'freshnessAlert': {
      AppLanguage.en: 'Freshness Alerts',
      AppLanguage.zh: '新鲜度提醒',
      AppLanguage.ms: 'Amaran Kesegaran',
    },
    'addBeforeForget': {
      AppLanguage.en: 'Add before you forget',
      AppLanguage.zh: '趁还记得先记下',
      AppLanguage.ms: 'Tambah sebelum lupa',
    },
    'toBuyList': {AppLanguage.en: 'To-Buy List', AppLanguage.zh: '待购清单', AppLanguage.ms: 'Senarai Beli'},
    'reminderTitle': {
      AppLanguage.en: 'Market Reminder',
      AppLanguage.zh: '市场提醒',
      AppLanguage.ms: 'Peringatan Pasar',
    },
    'reminderSub': {
      AppLanguage.en: 'Nudge me to log spending when I shop',
      AppLanguage.zh: '购物时提醒我记账',
      AppLanguage.ms: 'Ingatkan saya catat belanja',
    },
    'dwellFilter': {
      AppLanguage.en: 'Stay at least',
      AppLanguage.zh: '停留至少',
      AppLanguage.ms: 'Tinggal sekurang-kurangnya',
    },
    'exitPrompt': {
      AppLanguage.en: 'Ask for spending when I leave',
      AppLanguage.zh: '离开时询问花费',
      AppLanguage.ms: 'Tanya belanja bila saya keluar',
    },
    'manualSpendTitle': {
      AppLanguage.en: 'Log Cash Spending',
      AppLanguage.zh: '记录现金支出',
      AppLanguage.ms: 'Catat Belanja Tunai',
    },
    'manualSpendSub': {
      AppLanguage.en: 'For wet markets & shops without receipts',
      AppLanguage.zh: '适用于没有收据的巴刹和小店',
      AppLanguage.ms: 'Untuk pasar basah & kedai tanpa resit',
    },
    'saveBudget': {
      AppLanguage.en: 'Save to Budget',
      AppLanguage.zh: '保存到预算',
      AppLanguage.ms: 'Simpan ke Bajet',
    },
  };
}
