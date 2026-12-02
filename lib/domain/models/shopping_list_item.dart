import 'package:equatable/equatable.dart';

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
