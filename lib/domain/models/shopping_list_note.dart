import 'package:equatable/equatable.dart';

import 'shopping_list_item.dart';

/// One shopping trip note with its own checklist.
class ShoppingListNote extends Equatable {
  final String id;
  final String title;
  final String storeName;
  final String dateLabel;
  final List<ShoppingListItem> items;

  const ShoppingListNote({
    required this.id,
    required this.title,
    required this.storeName,
    required this.dateLabel,
    required this.items,
  });

  int get totalCount => items.length;

  int get boughtCount => items.where((item) => item.isDone).length;

  double get progress => totalCount == 0 ? 0.0 : boughtCount / totalCount;

  ShoppingListNote copyWith({List<ShoppingListItem>? items}) {
    return ShoppingListNote(
      id: id,
      title: title,
      storeName: storeName,
      dateLabel: dateLabel,
      items: items ?? this.items,
    );
  }

  @override
  List<Object?> get props => [id, title, storeName, dateLabel, items];
}
