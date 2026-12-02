part of 'shopping_list_bloc.dart';

abstract class ShoppingListEvent extends Equatable {
  const ShoppingListEvent();

  @override
  List<Object?> get props => [];
}

class ShoppingListStarted extends ShoppingListEvent {
  const ShoppingListStarted();
}

class ShoppingListItemAdded extends ShoppingListEvent {
  final String text;
  final String tag;
  const ShoppingListItemAdded(this.text, {this.tag = 'Note'});

  @override
  List<Object?> get props => [text, tag];
}

class ShoppingListItemToggled extends ShoppingListEvent {
  final String id;
  const ShoppingListItemToggled(this.id);

  @override
  List<Object?> get props => [id];
}

class ShoppingListItemRemoved extends ShoppingListEvent {
  final String id;
  const ShoppingListItemRemoved(this.id);

  @override
  List<Object?> get props => [id];
}
