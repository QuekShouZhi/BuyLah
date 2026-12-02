import '../../../domain/models/app_language.dart';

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
    'navPrices': {
      AppLanguage.en: 'Prices',
      AppLanguage.zh: '价格',
      AppLanguage.ms: 'Harga',
    },
    'quickActions': {
      AppLanguage.en: 'Quick Actions',
      AppLanguage.zh: '快捷操作',
      AppLanguage.ms: 'Tindakan Pantas',
    },
    'setBudget': {
      AppLanguage.en: 'Set Budget',
      AppLanguage.zh: '设定预算',
      AppLanguage.ms: 'Tetapkan Bajet',
    },
    'setBudgetSub': {
      AppLanguage.en: 'Monthly limit',
      AppLanguage.zh: '每月上限',
      AppLanguage.ms: 'Had bulanan',
    },
    'setBudgetTitle': {
      AppLanguage.en: 'Set Monthly Budget',
      AppLanguage.zh: '设定每月预算',
      AppLanguage.ms: 'Tetapkan Bajet Bulanan',
    },
    'charts': {
      AppLanguage.en: 'Charts',
      AppLanguage.zh: '图表',
      AppLanguage.ms: 'Carta',
    },
    'analytics': {
      AppLanguage.en: 'Analytics',
      AppLanguage.zh: '数据分析',
      AppLanguage.ms: 'Analitik',
    },
    'settings': {
      AppLanguage.en: 'Settings',
      AppLanguage.zh: '设置',
      AppLanguage.ms: 'Tetapan',
    },
    'language': {
      AppLanguage.en: 'Language',
      AppLanguage.zh: '语言',
      AppLanguage.ms: 'Bahasa',
    },
    'largeText': {
      AppLanguage.en: 'Large Text Mode',
      AppLanguage.zh: '大字体模式',
      AppLanguage.ms: 'Mod Teks Besar',
    },
    'largeTextSub': {
      AppLanguage.en: 'Bigger text for easier reading',
      AppLanguage.zh: '放大文字，阅读更轻松',
      AppLanguage.ms: 'Teks lebih besar untuk bacaan mudah',
    },
    'currency': {
      AppLanguage.en: 'Currency',
      AppLanguage.zh: '货币',
      AppLanguage.ms: 'Mata Wang',
    },
    'currencyAuto': {
      AppLanguage.en: 'Auto (GPS)',
      AppLanguage.zh: '自动 (GPS)',
      AppLanguage.ms: 'Auto (GPS)',
    },
    'currencyDetected': {
      AppLanguage.en: 'Detected location',
      AppLanguage.zh: '检测到的位置',
      AppLanguage.ms: 'Lokasi dikesan',
    },
    'geofenceSection': {
      AppLanguage.en: 'Location Reminders',
      AppLanguage.zh: '位置提醒',
      AppLanguage.ms: 'Peringatan Lokasi',
    },
    'profile': {
      AppLanguage.en: 'Profile',
      AppLanguage.zh: '个人资料',
      AppLanguage.ms: 'Profil',
    },
    'notifications': {
      AppLanguage.en: 'Notifications',
      AppLanguage.zh: '通知',
      AppLanguage.ms: 'Notifikasi',
    },
    'noNotifications': {
      AppLanguage.en: 'You\'re all caught up',
      AppLanguage.zh: '暂无新通知',
      AppLanguage.ms: 'Tiada notifikasi baharu',
    },
    'logCash': {
      AppLanguage.en: 'Log cash',
      AppLanguage.zh: '记录现金',
      AppLanguage.ms: 'Catat tunai',
    },
    'lifetimeStats': {
      AppLanguage.en: 'Lifetime Stats',
      AppLanguage.zh: '累计统计',
      AppLanguage.ms: 'Statistik Keseluruhan',
    },
    'savedSupermarkets': {
      AppLanguage.en: 'Saved Supermarkets',
      AppLanguage.zh: '收藏超市',
      AppLanguage.ms: 'Pasar Raya Disimpan',
    },
    'familySharing': {
      AppLanguage.en: 'Family Sharing',
      AppLanguage.zh: '家庭共享',
      AppLanguage.ms: 'Perkongsian Keluarga',
    },
    'familySharingSub': {
      AppLanguage.en: 'Share lists & budget with your household',
      AppLanguage.zh: '与家人共享清单与预算',
      AppLanguage.ms: 'Kongsi senarai & bajet dengan keluarga',
    },
    'inviteMember': {
      AppLanguage.en: 'Invite member',
      AppLanguage.zh: '邀请成员',
      AppLanguage.ms: 'Jemput ahli',
    },
    'householdTracker': {
      AppLanguage.en: 'Household Budget Tracker',
      AppLanguage.zh: '家庭预算记录',
      AppLanguage.ms: 'Penjejak Bajet Isi Rumah',
    },
    'receipts': {
      AppLanguage.en: 'Receipts',
      AppLanguage.zh: '收据',
      AppLanguage.ms: 'Resit',
    },
    'cashLogs': {
      AppLanguage.en: 'Cash Logs',
      AppLanguage.zh: '现金记录',
      AppLanguage.ms: 'Log Tunai',
    },
    'markets': {
      AppLanguage.en: 'Markets',
      AppLanguage.zh: '市场',
      AppLanguage.ms: 'Pasar',
    },
    'members': {
      AppLanguage.en: 'Members',
      AppLanguage.zh: '位成员',
      AppLanguage.ms: 'Ahli',
    },
    'addStore': {
      AppLanguage.en: '+ Add',
      AppLanguage.zh: '+ 添加',
      AppLanguage.ms: '+ Tambah',
    },
    'inviteFamily': {
      AppLanguage.en: '+ Invite Family',
      AppLanguage.zh: '+ 邀请家人',
      AppLanguage.ms: '+ Jemput Keluarga',
    },
    'savedSupermarketsMySg': {
      AppLanguage.en: 'Saved Supermarkets (MY & SG)',
      AppLanguage.zh: '收藏超市（马新）',
      AppLanguage.ms: 'Pasar Raya Disimpan (MY & SG)',
    },
    'newNote': {
      AppLanguage.en: '+ New Note',
      AppLanguage.zh: '+ 新清单',
      AppLanguage.ms: '+ Nota Baru',
    },
    'newNoteTitle': {
      AppLanguage.en: 'New shopping note',
      AppLanguage.zh: '新建购物清单',
      AppLanguage.ms: 'Nota beli-belah baharu',
    },
    'noteTitle': {
      AppLanguage.en: 'Note title',
      AppLanguage.zh: '清单名称',
      AppLanguage.ms: 'Tajuk nota',
    },
    'storeOptional': {
      AppLanguage.en: 'Store (optional)',
      AppLanguage.zh: '商店（可选）',
      AppLanguage.ms: 'Kedai (pilihan)',
    },
    'create': {
      AppLanguage.en: 'Create',
      AppLanguage.zh: '创建',
      AppLanguage.ms: 'Cipta',
    },
    'priceTracker': {
      AppLanguage.en: 'Price Tracker',
      AppLanguage.zh: '价格追踪',
      AppLanguage.ms: 'Penjejak Harga',
    },
    'priceTrackerSub': {
      AppLanguage.en: 'Track how grocery prices change',
      AppLanguage.zh: '追踪杂货价格变化',
      AppLanguage.ms: 'Jejak perubahan harga barangan',
    },
    'priceSearchHint': {
      AppLanguage.en: 'Search eggs, milk, rice…',
      AppLanguage.zh: '搜索鸡蛋、牛奶、白米…',
      AppLanguage.ms: 'Cari telur, susu, beras…',
    },
    'filterAll': {
      AppLanguage.en: 'All',
      AppLanguage.zh: '全部',
      AppLanguage.ms: 'Semua',
    },
    'filterUp': {
      AppLanguage.en: 'Price Up',
      AppLanguage.zh: '涨价',
      AppLanguage.ms: 'Harga Naik',
    },
    'filterDown': {
      AppLanguage.en: 'Price Drop',
      AppLanguage.zh: '降价',
      AppLanguage.ms: 'Harga Turun',
    },
    'priceHistory': {
      AppLanguage.en: 'Price history',
      AppLanguage.zh: '价格走势',
      AppLanguage.ms: 'Sejarah harga',
    },
    'storeCompare': {
      AppLanguage.en: 'Store comparison',
      AppLanguage.zh: '商店比价',
      AppLanguage.ms: 'Perbandingan kedai',
    },
    'cheapest': {
      AppLanguage.en: 'Cheapest',
      AppLanguage.zh: '最便宜',
      AppLanguage.ms: 'Termurah',
    },
    'askAiTitle': {
      AppLanguage.en: 'Ask BuyLah AI',
      AppLanguage.zh: '问 BuyLah AI',
      AppLanguage.ms: 'Tanya BuyLah AI',
    },
    'askAiHint': {
      AppLanguage.en: 'Ask about recipes, budget, prices…',
      AppLanguage.zh: '询问食谱、预算、价格…',
      AppLanguage.ms: 'Tanya resipi, bajet, harga…',
    },
    'scanItem': {
      AppLanguage.en: 'Scan Item',
      AppLanguage.zh: '扫描物品',
      AppLanguage.ms: 'Imbas Barang',
    },
  };
}
