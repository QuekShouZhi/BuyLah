import 'package:material_ui/material_ui.dart';

import '../../domain/models/app_language.dart';
import '../../domain/models/grocery_category.dart';
import '../../domain/models/grocery_transaction.dart';
import '../../domain/models/item_lookup_result.dart';
import '../../domain/models/monthly_spend_point.dart';
import '../../domain/models/receipt_line.dart';
import '../../domain/models/receipt_scan.dart';
import '../../domain/models/shopping_list_item.dart';
import '../../domain/models/shopping_list_note.dart';
import 'grocery_repository.dart';

/// Placeholder data so the UI can be developed before Supabase is connected.
/// Replace with `GroceryRepositoryRemote` (Supabase) later.
class GroceryRepositoryMock implements GroceryRepository {
  const GroceryRepositoryMock();

  @override
  Future<double> getMonthlyBudget() async => 1000.0;

  @override
  Future<List<GroceryCategory>> getCategories() async => const [
        GroceryCategory(
          id: 'produce',
          icon: '🥬',
          color: Color(0xFF10B981),
          names: {
            AppLanguage.en: 'Fresh Produce',
            AppLanguage.zh: '新鲜蔬果',
            AppLanguage.ms: 'Sayur & Buah',
          },
          amount: 185.50,
          itemCount: 14,
        ),
        GroceryCategory(
          id: 'meat',
          icon: '🍗',
          color: Color(0xFFF97316),
          names: {
            AppLanguage.en: 'Meat & Seafood',
            AppLanguage.zh: '肉类海鲜',
            AppLanguage.ms: 'Daging & Ikan',
          },
          amount: 210.00,
          itemCount: 8,
        ),
        GroceryCategory(
          id: 'dairy',
          icon: '🥛',
          color: Color(0xFF3B82F6),
          names: {
            AppLanguage.en: 'Dairy & Eggs',
            AppLanguage.zh: '蛋奶烘焙',
            AppLanguage.ms: 'Tenusu & Telur',
          },
          amount: 98.00,
          itemCount: 6,
        ),
        GroceryCategory(
          id: 'pantry',
          icon: '🍚',
          color: Color(0xFFF59E0B),
          names: {
            AppLanguage.en: 'Pantry & Oil',
            AppLanguage.zh: '粮油干货',
            AppLanguage.ms: 'Barangan Dapur',
          },
          amount: 122.00,
          itemCount: 9,
        ),
        GroceryCategory(
          id: 'home',
          icon: '🧴',
          color: Color(0xFF8B5CF6),
          names: {
            AppLanguage.en: 'Household',
            AppLanguage.zh: '日用清洁',
            AppLanguage.ms: 'Keperluan Rumah',
          },
          amount: 70.00,
          itemCount: 4,
        ),
      ];

  @override
  Future<List<GroceryTransaction>> getTransactions() async => const [
        GroceryTransaction(
          id: 't1',
          title: 'Organic Broccoli & Spinach',
          storeName: 'Jaya Grocer',
          dateLabel: 'Today',
          amount: 18.50,
          categoryId: 'produce',
          source: 'receipt_ocr',
        ),
        GroceryTransaction(
          id: 't2',
          title: 'Fresh Chicken Thigh (1kg)',
          storeName: 'NTUC FairPrice',
          dateLabel: 'Yesterday',
          amount: 19.90,
          categoryId: 'meat',
          source: 'receipt_ocr',
        ),
        GroceryTransaction(
          id: 't3',
          title: 'Farm Fresh Milk 2L',
          storeName: '99 Speedmart',
          dateLabel: '2 days ago',
          amount: 13.80,
          categoryId: 'dairy',
          source: 'receipt_ocr',
        ),
        GroceryTransaction(
          id: 't4',
          title: 'Jasmine Fragrant Rice 5kg',
          storeName: 'Sheng Siong',
          dateLabel: '3 days ago',
          amount: 32.90,
          categoryId: 'pantry',
          source: 'receipt_ocr',
        ),
      ];

  @override
  Future<List<MonthlySpendPoint>> getSixMonthTrend() async => const [
        MonthlySpendPoint('Jul', 740),
        MonthlySpendPoint('Aug', 690),
        MonthlySpendPoint('Sep', 810),
        MonthlySpendPoint('Oct', 650),
        MonthlySpendPoint('Nov', 745),
        MonthlySpendPoint('Dec', 685.5),
      ];

  @override
  Future<List<ShoppingListNote>> getShoppingNotes() async => const [
        ShoppingListNote(
          id: 'note1',
          title: 'Weekly Groceries',
          storeName: 'NTUC FairPrice',
          dateLabel: 'Today',
          items: [
            ShoppingListItem(id: 'n1i1', text: '🥛 Farm Fresh Milk (2L)', isDone: true, tag: 'Dairy'),
            ShoppingListItem(id: 'n1i2', text: '🍞 Wholemeal Bread', isDone: true, tag: 'Bakery'),
            ShoppingListItem(id: 'n1i3', text: '🧄 Garlic & Red Onions', isDone: false, tag: 'Produce'),
            ShoppingListItem(id: 'n1i4', text: '🍗 Chicken Wing for Curry', isDone: false, tag: 'Meat'),
            ShoppingListItem(id: 'n1i5', text: '🧻 Kitchen Towel Roll', isDone: false, tag: 'Home'),
          ],
        ),
        ShoppingListNote(
          id: 'note2',
          title: 'Pasar Pagi Run',
          storeName: 'Pasar Pagi',
          dateLabel: 'Saturday',
          items: [
            ShoppingListItem(id: 'n2i1', text: '🥬 Kai Lan', isDone: false, tag: 'Produce'),
            ShoppingListItem(id: 'n2i2', text: '🐟 Ikan Kembung', isDone: false, tag: 'Seafood'),
            ShoppingListItem(id: 'n2i3', text: '🥭 Mango (2 pcs)', isDone: false, tag: 'Fruit'),
          ],
        ),
        ShoppingListNote(
          id: 'note3',
          title: 'Household Top-up',
          storeName: '99 Speedmart',
          dateLabel: 'Next week',
          items: [
            ShoppingListItem(id: 'n3i1', text: '🧴 Dish Soap', isDone: true, tag: 'Home'),
            ShoppingListItem(id: 'n3i2', text: '🧼 Laundry Detergent', isDone: false, tag: 'Home'),
          ],
        ),
      ];

  @override
  Future<List<String>> getQuickAddPresets() async => const [
        '🥚 Eggs (Grade A)',
        '🥬 Kai Lan',
        '🧴 Dish Soap',
        '🍚 Jasmine Rice',
      ];

  @override
  Future<ReceiptScan> scanReceipt() async => const ReceiptScan(
        storeName: "Lotus's",
        lines: [
          ReceiptLine('BROCCOLI FRESH', 5.90),
          ReceiptLine('CHICKEN BREAST', 16.50),
          ReceiptLine('FRESH MILK 2L', 13.20),
          ReceiptLine('COOKING OIL 2KG', 13.30),
        ],
        categoryBreakdown: {
          'produce': 5.90,
          'meat': 16.50,
          'dairy': 13.20,
          'pantry': 13.30,
        },
      );

  @override
  Future<ItemLookupResult> lookupItem() async => const ItemLookupResult(
        icon: '🌿',
        shortName: 'Daun Kesum',
        title: 'Daun Kesum (Vietnamese Coriander)',
        description:
            'Aromatic herb essential for Malaysian & Singaporean Asam Laksa and Asam Pedas. '
            'Adds a fresh, peppery citrus aroma that removes fishy odors in soups.',
        listText: '🌿 Daun Kesum (Laksa Leaf)',
      );
}
