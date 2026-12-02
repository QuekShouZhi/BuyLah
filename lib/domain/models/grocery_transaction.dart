import 'package:equatable/equatable.dart';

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
