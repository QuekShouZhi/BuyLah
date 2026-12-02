import 'package:equatable/equatable.dart';

import 'price_point.dart';
import 'store_price.dart';

/// A tracked product with its price history and per-store prices.
class ProductPriceTrend extends Equatable {
  final String id;
  final String icon;
  final String name;
  final String unit;
  final double currentPrice;
  final double previousPrice;
  final List<PricePoint> history;
  final List<StorePrice> storePrices;

  const ProductPriceTrend({
    required this.id,
    required this.icon,
    required this.name,
    required this.unit,
    required this.currentPrice,
    required this.previousPrice,
    required this.history,
    required this.storePrices,
  });

  /// Percent change from the previous price to the current price.
  double get changePercent =>
      previousPrice == 0 ? 0.0 : (currentPrice - previousPrice) / previousPrice * 100;

  bool get isUp => currentPrice > previousPrice;

  bool get isDown => currentPrice < previousPrice;

  StorePrice? get cheapestStore {
    if (storePrices.isEmpty) return null;
    return storePrices.reduce((a, b) => a.price <= b.price ? a : b);
  }

  @override
  List<Object?> get props =>
      [id, icon, name, unit, currentPrice, previousPrice, history, storePrices];
}
