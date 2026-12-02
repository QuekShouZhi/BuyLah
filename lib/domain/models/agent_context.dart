import 'package:equatable/equatable.dart';

import 'product_price_trend.dart';

/// Snapshot of the user's data given to the AI agent so replies are personal.
class AgentContext extends Equatable {
  final String currencySymbol;
  final double monthlyBudget;
  final double totalSpent;
  final String? topCategoryName;
  final List<ProductPriceTrend> products;

  const AgentContext({
    required this.currencySymbol,
    required this.monthlyBudget,
    required this.totalSpent,
    required this.topCategoryName,
    required this.products,
  });

  @override
  List<Object?> get props =>
      [currencySymbol, monthlyBudget, totalSpent, topCategoryName, products];
}
