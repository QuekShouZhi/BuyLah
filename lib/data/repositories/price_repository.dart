import '../../domain/models/product_price_trend.dart';

/// Product prices over time and across stores.
abstract class PriceRepository {
  Future<List<ProductPriceTrend>> getProducts();
}
