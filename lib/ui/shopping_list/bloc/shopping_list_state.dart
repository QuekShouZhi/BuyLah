part of 'shopping_list_bloc.dart';

enum ShoppingListStatus { initial, loading, loaded }

class ShoppingListState extends Equatable {
  final ShoppingListStatus status;
  final List<ShoppingListItem> items;
  final List<String> quickAddPresets;

  const ShoppingListState({
    this.status = ShoppingListStatus.initial,
    this.items = const [],
    this.quickAddPresets = const [],
  });

  int get remainingCount => items.where((item) => !item.isDone).length;

  ShoppingListState copyWith({
    ShoppingListStatus? status,
    List<ShoppingListItem>? items,
    List<String>? quickAddPresets,
  }) {
    return ShoppingListState(
      status: status ?? this.status,
      items: items ?? this.items,
      quickAddPresets: quickAddPresets ?? this.quickAddPresets,
    );
  }

  @override
  List<Object?> get props => [status, items, quickAddPresets];
}
