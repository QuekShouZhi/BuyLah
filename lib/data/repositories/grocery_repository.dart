import '../../domain/models/freshness_alert.dart';
import '../../domain/models/grocery_category.dart';
import '../../domain/models/grocery_transaction.dart';
import '../../domain/models/item_lookup_result.dart';
import '../../domain/models/monthly_spend_point.dart';
import '../../domain/models/receipt_scan.dart';
import '../../domain/models/shopping_list_item.dart';

/// Single data source for all features.
/// Today: [GroceryRepositoryMock]. Later: a Supabase-backed implementation.
abstract class GroceryRepository {
  Future<double> getMonthlyBudget();
  Future<List<GroceryCategory>> getCategories();
  Future<List<GroceryTransaction>> getTransactions();
  Future<List<MonthlySpendPoint>> getSixMonthTrend();

  Future<List<ShoppingListItem>> getShoppingList();
  Future<List<String>> getQuickAddPresets();

  Future<List<FreshnessAlert>> getFreshnessAlerts();

  Future<ReceiptScan> scanReceipt();
  Future<ItemLookupResult> lookupItem();
}
