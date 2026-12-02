import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/repositories/grocery_repository.dart';
import '../../../domain/models/freshness_alert.dart';

part 'item_category_event.dart';
part 'item_category_state.dart';

class ItemCategoryBloc extends Bloc<ItemCategoryEvent, ItemCategoryState> {
  final GroceryRepository _repository;

  ItemCategoryBloc({required this._repository}) : super(const ItemCategoryState()) {
    on<ItemCategoryStarted>(_onStarted);
  }

  Future<void> _onStarted(
    ItemCategoryStarted event,
    Emitter<ItemCategoryState> emit,
  ) async {
    emit(state.copyWith(status: ItemCategoryStatus.loading));
    final alerts = await _repository.getFreshnessAlerts();
    emit(state.copyWith(status: ItemCategoryStatus.loaded, freshnessAlerts: alerts));
  }
}
