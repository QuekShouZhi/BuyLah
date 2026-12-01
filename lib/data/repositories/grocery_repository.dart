import '../../models/grocery_models.dart';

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
