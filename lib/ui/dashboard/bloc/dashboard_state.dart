part of 'dashboard_bloc.dart';

enum DashboardStatus { initial, loading, loaded }

class DashboardState extends Equatable {
  final DashboardStatus status;
  final double monthlyBudget;
  final List<GroceryCategory> categories;
  final List<GroceryTransaction> transactions;
  final List<MonthlySpendPoint> sixMonthTrend;
  final String? selectedCategoryId;

  const DashboardState({
    this.status = DashboardStatus.initial,
    this.monthlyBudget = 0,
    this.categories = const [],
    this.transactions = const [],
    this.sixMonthTrend = const [],
    this.selectedCategoryId,
  });

  bool get isLoaded => status == DashboardStatus.loaded;

  double get totalSpent => categories.fold(0.0, (sum, c) => sum + c.amount);

  double get remainingBudget =>
      (monthlyBudget - totalSpent).clamp(0.0, double.infinity).toDouble();

  double get progressRatio =>
      monthlyBudget <= 0 ? 0.0 : (totalSpent / monthlyBudget).clamp(0.0, 1.0).toDouble();

  List<GroceryTransaction> get filteredTransactions {
    if (selectedCategoryId == null) return transactions;
    return transactions.where((tx) => tx.categoryId == selectedCategoryId).toList();
  }

  DashboardState copyWith({
    DashboardStatus? status,
    double? monthlyBudget,
    List<GroceryCategory>? categories,
    List<GroceryTransaction>? transactions,
    List<MonthlySpendPoint>? sixMonthTrend,
    String? selectedCategoryId,
    bool clearFilter = false,
  }) {
    return DashboardState(
      status: status ?? this.status,
      monthlyBudget: monthlyBudget ?? this.monthlyBudget,
      categories: categories ?? this.categories,
      transactions: transactions ?? this.transactions,
      sixMonthTrend: sixMonthTrend ?? this.sixMonthTrend,
      selectedCategoryId: clearFilter ? null : (selectedCategoryId ?? this.selectedCategoryId),
    );
  }

  @override
  List<Object?> get props => [
        status,
        monthlyBudget,
        categories,
        transactions,
        sixMonthTrend,
        selectedCategoryId,
      ];
}
