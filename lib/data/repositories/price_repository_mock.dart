import '../../domain/models/price_point.dart';
import '../../domain/models/product_price_trend.dart';
import '../../domain/models/store_price.dart';
import 'price_repository.dart';

/// Placeholder price data. Replace with a Supabase-backed repository later.
class PriceRepositoryMock implements PriceRepository {
  const PriceRepositoryMock();

  @override
  Future<List<ProductPriceTrend>> getProducts() async => const [
        ProductPriceTrend(
          id: 'eggs',
          icon: '🥚',
          name: 'Eggs (Grade A)',
          unit: '10 pcs',
          currentPrice: 4.35,
          previousPrice: 3.87,
          history: [
            PricePoint('Jul', 3.60),
            PricePoint('Aug', 3.68),
            PricePoint('Sep', 3.75),
            PricePoint('Oct', 3.80),
            PricePoint('Nov', 3.87),
            PricePoint('Dec', 4.35),
          ],
          storePrices: [
            StorePrice("Lotus's", 4.35),
            StorePrice('Jaya Grocer', 4.80),
            StorePrice('NTUC FairPrice', 4.55),
            StorePrice('Sheng Siong', 4.25),
          ],
        ),
        ProductPriceTrend(
          id: 'milk',
          icon: '🥛',
          name: 'Fresh Milk',
          unit: '2 L',
          currentPrice: 13.80,
          previousPrice: 14.65,
          history: [
            PricePoint('Jul', 14.20),
            PricePoint('Aug', 14.35),
            PricePoint('Sep', 14.50),
            PricePoint('Oct', 14.80),
            PricePoint('Nov', 14.65),
            PricePoint('Dec', 13.80),
          ],
          storePrices: [
            StorePrice("Lotus's", 13.90),
            StorePrice('Jaya Grocer', 14.90),
            StorePrice('NTUC FairPrice', 14.20),
            StorePrice('Sheng Siong', 13.80),
          ],
        ),
        ProductPriceTrend(
          id: 'rice',
          icon: '🍚',
          name: 'Jasmine Rice',
          unit: '5 kg',
          currentPrice: 32.90,
          previousPrice: 31.40,
          history: [
            PricePoint('Jul', 30.00),
            PricePoint('Aug', 30.50),
            PricePoint('Sep', 31.00),
            PricePoint('Oct', 31.20),
            PricePoint('Nov', 31.40),
            PricePoint('Dec', 32.90),
          ],
          storePrices: [
            StorePrice("Lotus's", 32.90),
            StorePrice('Jaya Grocer', 34.50),
            StorePrice('NTUC FairPrice', 33.20),
            StorePrice('Sheng Siong', 32.50),
          ],
        ),
        ProductPriceTrend(
          id: 'oil',
          icon: '🛢️',
          name: 'Cooking Oil',
          unit: '2 kg',
          currentPrice: 11.90,
          previousPrice: 12.60,
          history: [
            PricePoint('Jul', 13.20),
            PricePoint('Aug', 13.00),
            PricePoint('Sep', 12.90),
            PricePoint('Oct', 12.80),
            PricePoint('Nov', 12.60),
            PricePoint('Dec', 11.90),
          ],
          storePrices: [
            StorePrice("Lotus's", 11.90),
            StorePrice('Jaya Grocer', 13.10),
            StorePrice('NTUC FairPrice', 12.40),
            StorePrice('Sheng Siong', 11.70),
          ],
        ),
        ProductPriceTrend(
          id: 'chicken',
          icon: '🍗',
          name: 'Chicken Breast',
          unit: '1 kg',
          currentPrice: 15.90,
          previousPrice: 14.90,
          history: [
            PricePoint('Jul', 14.20),
            PricePoint('Aug', 14.50),
            PricePoint('Sep', 14.60),
            PricePoint('Oct', 14.80),
            PricePoint('Nov', 14.90),
            PricePoint('Dec', 15.90),
          ],
          storePrices: [
            StorePrice("Lotus's", 15.90),
            StorePrice('Jaya Grocer', 17.20),
            StorePrice('NTUC FairPrice', 16.10),
            StorePrice('Sheng Siong', 15.50),
          ],
        ),
        ProductPriceTrend(
          id: 'kailan',
          icon: '🥬',
          name: 'Kai Lan',
          unit: '500 g',
          currentPrice: 3.80,
          previousPrice: 4.10,
          history: [
            PricePoint('Jul', 3.90),
            PricePoint('Aug', 4.00),
            PricePoint('Sep', 4.30),
            PricePoint('Oct', 4.20),
            PricePoint('Nov', 4.10),
            PricePoint('Dec', 3.80),
          ],
          storePrices: [
            StorePrice("Lotus's", 3.80),
            StorePrice('Jaya Grocer', 4.50),
            StorePrice('NTUC FairPrice', 4.00),
            StorePrice('Sheng Siong', 3.70),
          ],
        ),
      ];
}
