import 'package:equatable/equatable.dart';
import 'package:material_ui/material_ui.dart';

import '../core/app_theme.dart';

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

/// One logged purchase. `source` is `receipt_ocr` or `manual_cash`.
class GroceryTransaction extends Equatable {
  final String id;
  final String title;
  final String storeName;
  final String dateLabel;
  final double amount;
  final String categoryId;
  final String source;

  const GroceryTransaction({
    required this.id,
    required this.title,
    required this.storeName,
    required this.dateLabel,
    required this.amount,
    required this.categoryId,
    required this.source,
  });

  @override
  List<Object?> get props => [id, title, storeName, dateLabel, amount, categoryId, source];
}

class MonthlySpendPoint extends Equatable {
  final String monthLabel;
  final double amount;

  const MonthlySpendPoint(this.monthLabel, this.amount);

  @override
  List<Object?> get props => [monthLabel, amount];
}

class ShoppingListItem extends Equatable {
  final String id;
  final String text;
  final bool isDone;
  final String tag;

  const ShoppingListItem({
    required this.id,
    required this.text,
    required this.isDone,
    required this.tag,
  });

  ShoppingListItem copyWith({bool? isDone}) {
    return ShoppingListItem(
      id: id,
      text: text,
      isDone: isDone ?? this.isDone,
      tag: tag,
    );
  }

  @override
  List<Object?> get props => [id, text, isDone, tag];
}

class FreshnessAlert extends Equatable {
  final String icon;
  final String name;
  final int daysLeft;

  const FreshnessAlert({
    required this.icon,
    required this.name,
    required this.daysLeft,
  });

  bool get isUrgent => daysLeft <= 2;

  @override
  List<Object?> get props => [icon, name, daysLeft];
}

class ReceiptLine extends Equatable {
  final String name;
  final double amount;

  const ReceiptLine(this.name, this.amount);

  @override
  List<Object?> get props => [name, amount];
}

/// Parsed result of a scanned receipt (will come from Gemini OCR later).
class ReceiptScan extends Equatable {
  final String storeName;
  final List<ReceiptLine> lines;
  final Map<String, double> categoryBreakdown;

  const ReceiptScan({
    required this.storeName,
    required this.lines,
    required this.categoryBreakdown,
  });

  double get total => lines.fold(0.0, (sum, line) => sum + line.amount);

  @override
  List<Object?> get props => [storeName, lines, categoryBreakdown];
}

/// Result of the "What is this?" AI lookup.
class ItemLookupResult extends Equatable {
  final String icon;
  final String shortName;
  final String title;
  final String description;
  final String listText;

  const ItemLookupResult({
    required this.icon,
    required this.shortName,
    required this.title,
    required this.description,
    required this.listText,
  });

  @override
  List<Object?> get props => [icon, shortName, title, description, listText];
}
