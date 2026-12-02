part of 'prices_bloc.dart';

abstract class PricesEvent extends Equatable {
  const PricesEvent();

  @override
  List<Object?> get props => [];
}

class PricesStarted extends PricesEvent {
  const PricesStarted();
}

class PricesSearchChanged extends PricesEvent {
  final String query;
  const PricesSearchChanged(this.query);

  @override
  List<Object?> get props => [query];
}

class PricesFilterChanged extends PricesEvent {
  final PriceFilter filter;
  const PricesFilterChanged(this.filter);

  @override
  List<Object?> get props => [filter];
}

/// Expand or collapse a product's history chart and store comparison.
class PricesProductToggled extends PricesEvent {
  final String productId;
  const PricesProductToggled(this.productId);

  @override
  List<Object?> get props => [productId];
}
