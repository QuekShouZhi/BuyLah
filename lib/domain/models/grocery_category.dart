import 'dart:ui';

import 'package:equatable/equatable.dart';

import 'app_language.dart';

/// A spending category (e.g. Fresh Produce) with its running total.
class GroceryCategory extends Equatable {
  final String id;
  final String icon;
  final Color color;
  final Map<AppLanguage, String> names;
  final double amount;
  final int itemCount;

  const GroceryCategory({
    required this.id,
    required this.icon,
    required this.color,
    required this.names,
    required this.amount,
    required this.itemCount,
  });

  String nameFor(AppLanguage lang) => names[lang] ?? names[AppLanguage.en] ?? id;

  GroceryCategory copyWith({double? amount, int? itemCount}) {
    return GroceryCategory(
      id: id,
      icon: icon,
      color: color,
      names: names,
      amount: amount ?? this.amount,
      itemCount: itemCount ?? this.itemCount,
    );
  }

  @override
  List<Object?> get props => [id, icon, color, names, amount, itemCount];
}
