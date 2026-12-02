import 'package:material_ui/material_ui.dart';

import '../../../domain/models/app_language.dart';
import '../../../domain/models/product_price_trend.dart';
import '../../core/localization/app_strings.dart';
import '../../core/themes/app_theme.dart';
import 'price_history_chart.dart';
import 'store_price_comparison.dart';

/// Product row with current/previous price and a colour-coded % change.
/// Expands to show the price history chart and store comparison.
class PriceProductCard extends StatelessWidget {
  final AppLanguage lang;
  final String currencySymbol;
  final ProductPriceTrend product;
  final bool isExpanded;
  final VoidCallback onTap;

  const PriceProductCard({
    super.key,
    required this.lang,
    required this.currencySymbol,
    required this.product,
    required this.isExpanded,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final percent = product.changePercent;
    final isUp = product.isUp;
    final isDown = product.isDown;
    final color = isUp ? AppTheme.rose600 : (isDown ? AppTheme.emerald600 : AppTheme.textSecondary);
    final bg = isUp ? AppTheme.rose50 : (isDown ? AppTheme.emerald50 : const Color(0xFFF1F5F9));
    final arrow = isUp ? '↑' : (isDown ? '↓' : '–');
    final sign = percent > 0 ? '+' : '';

    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(product.icon, style: const TextStyle(fontSize: 30)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          product.name,
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                        ),
                        Text(
                          '$currencySymbol ${product.currentPrice.toStringAsFixed(2)} / ${product.unit}'
                          '  ·  was ${product.previousPrice.toStringAsFixed(2)}',
                          style: const TextStyle(fontSize: 13, color: AppTheme.textSecondary),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(14)),
                    child: Text(
                      '$arrow $sign${percent.toStringAsFixed(1)}%',
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: color),
                    ),
                  ),
                ],
              ),
              if (isExpanded) ...[
                const SizedBox(height: 16),
                Text(
                  AppStrings.t(lang, 'priceHistory'),
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 8),
                PriceHistoryChart(history: product.history, lineColor: color),
                const SizedBox(height: 16),
                Text(
                  AppStrings.t(lang, 'storeCompare'),
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 8),
                StorePriceComparison(
                  lang: lang,
                  currencySymbol: currencySymbol,
                  storePrices: product.storePrices,
                  cheapest: product.cheapestStore,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
