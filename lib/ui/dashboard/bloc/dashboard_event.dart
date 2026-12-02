part of 'dashboard_bloc.dart';

abstract class DashboardEvent extends Equatable {
  const DashboardEvent();

  @override
  List<Object?> get props => [];
}

/// Load budget, categories, transactions and trend.
class DashboardStarted extends DashboardEvent {
  const DashboardStarted();
}

/// Filter the dashboard by a category. `null` clears the filter.
class DashboardCategoryFilterChanged extends DashboardEvent {
  final String? categoryId;
  const DashboardCategoryFilterChanged(this.categoryId);

  @override
  List<Object?> get props => [categoryId];
}

class DashboardManualSpendingAdded extends DashboardEvent {
  final double amount;
  final String description;
  final String categoryId;

  const DashboardManualSpendingAdded({
    required this.amount,
    required this.description,
    required this.categoryId,
  });

  @override
  List<Object?> get props => [amount, description, categoryId];
}

class DashboardReceiptAdded extends DashboardEvent {
  final String storeName;
  final Map<String, double> categoryBreakdown;

  const DashboardReceiptAdded({
    required this.storeName,
    required this.categoryBreakdown,
  });

  @override
  List<Object?> get props => [storeName, categoryBreakdown];
}

/// Set the monthly budget limit.
class DashboardMonthlyBudgetUpdated extends DashboardEvent {
  final double amount;
  const DashboardMonthlyBudgetUpdated(this.amount);

  @override
  List<Object?> get props => [amount];
}
