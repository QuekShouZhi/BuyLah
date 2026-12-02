import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../data/repositories/price_repository.dart';
import '../../../domain/models/product_price_trend.dart';

part 'prices_event.dart';
part 'prices_state.dart';

class PricesBloc extends Bloc<PricesEvent, PricesState> {
  final PriceRepository _repository;

  PricesBloc({required this._repository}) : super(const PricesState()) {
    on<PricesStarted>(_onStarted);
    on<PricesSearchChanged>((event, emit) => emit(state.copyWith(query: event.query)));
    on<PricesFilterChanged>((event, emit) => emit(state.copyWith(filter: event.filter)));
    on<PricesProductToggled>(_onProductToggled);
  }

  Future<void> _onStarted(PricesStarted event, Emitter<PricesState> emit) async {
    emit(state.copyWith(status: PricesStatus.loading));
    final products = await _repository.getProducts();
    emit(state.copyWith(status: PricesStatus.loaded, products: products));
  }

  /// Tapping the open product collapses it; tapping another opens that one.
  void _onProductToggled(PricesProductToggled event, Emitter<PricesState> emit) {
    if (state.expandedProductId == event.productId) {
      emit(state.copyWith(clearExpanded: true));
    } else {
      emit(state.copyWith(expandedProductId: event.productId));
    }
  }
}
