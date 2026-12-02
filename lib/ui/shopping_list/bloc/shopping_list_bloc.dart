import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/repositories/grocery_repository.dart';
import '../../../domain/models/shopping_list_item.dart';

part 'shopping_list_event.dart';
part 'shopping_list_state.dart';

class ShoppingListBloc extends Bloc<ShoppingListEvent, ShoppingListState> {
  final GroceryRepository _repository;

  ShoppingListBloc({required this._repository}) : super(const ShoppingListState()) {
    on<ShoppingListStarted>(_onStarted);
    on<ShoppingListItemAdded>(_onItemAdded);
    on<ShoppingListItemToggled>(_onItemToggled);
    on<ShoppingListItemRemoved>(_onItemRemoved);
  }

  Future<void> _onStarted(
    ShoppingListStarted event,
    Emitter<ShoppingListState> emit,
  ) async {
    emit(state.copyWith(status: ShoppingListStatus.loading));
    final items = await _repository.getShoppingList();
    final presets = await _repository.getQuickAddPresets();
    emit(state.copyWith(
      status: ShoppingListStatus.loaded,
      items: items,
      quickAddPresets: presets,
    ));
  }

  void _onItemAdded(ShoppingListItemAdded event, Emitter<ShoppingListState> emit) {
    final text = event.text.trim();
    if (text.isEmpty) return;
    final newItem = ShoppingListItem(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      text: text,
      isDone: false,
      tag: event.tag,
    );
    emit(state.copyWith(items: [newItem, ...state.items]));
  }

  void _onItemToggled(ShoppingListItemToggled event, Emitter<ShoppingListState> emit) {
    final updated = state.items
        .map((item) => item.id == event.id ? item.copyWith(isDone: !item.isDone) : item)
        .toList();
    emit(state.copyWith(items: updated));
  }

  void _onItemRemoved(ShoppingListItemRemoved event, Emitter<ShoppingListState> emit) {
    emit(state.copyWith(
      items: state.items.where((item) => item.id != event.id).toList(),
    ));
  }
}
