part of 'prices_bloc.dart';

enum PricesStatus { initial, loading, loaded }

enum PriceFilter { all, up, down }

class PricesState extends Equatable {
  final PricesStatus status;
  final List<ProductPriceTrend> products;
  final String query;
  final PriceFilter filter;
  final String? expandedProductId;

  const PricesState({
    this.status = PricesStatus.initial,
    this.products = const [],
    this.query = '',
    this.filter = PriceFilter.all,
    this.expandedProductId,
  });

  /// Products matching the search text and the Up / Down filter.
  List<ProductPriceTrend> get visibleProducts {
    final text = query.trim().toLowerCase();
    return products.where((product) {
      final matchesQuery = text.isEmpty || product.name.toLowerCase().contains(text);
      final matchesFilter = switch (filter) {
        PriceFilter.all => true,
        PriceFilter.up => product.isUp,
        PriceFilter.down => product.isDown,
      };
      return matchesQuery && matchesFilter;
    }).toList();
  }

  PricesState copyWith({
    PricesStatus? status,
    List<ProductPriceTrend>? products,
    String? query,
    PriceFilter? filter,
    String? expandedProductId,
    bool clearExpanded = false,
  }) {
    return PricesState(
      status: status ?? this.status,
      products: products ?? this.products,
      query: query ?? this.query,
      filter: filter ?? this.filter,
      expandedProductId: clearExpanded ? null : (expandedProductId ?? this.expandedProductId),
    );
  }

  @override
  List<Object?> get props => [status, products, query, filter, expandedProductId];
}
