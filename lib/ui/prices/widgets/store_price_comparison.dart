import 'package:material_ui/material_ui.dart';

import '../../../domain/models/app_language.dart';
import '../../../domain/models/store_price.dart';
import '../../core/localization/app_strings.dart';
import '../../core/themes/app_theme.dart';

/// Per-store prices for one product, cheapest highlighted.
class StorePriceComparison extends StatelessWidget {
  final AppLanguage lang;
  final String currencySymbol;
  final List<StorePrice> storePrices;
  final StorePrice? cheapest;

  const StorePriceComparison({
    super.key,
    required this.lang,
    required this.currencySymbol,
    required this.storePrices,
    required this.cheapest,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final store in storePrices)
          Container(
            margin: const EdgeInsets.only(bottom: 6),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: store == cheapest ? AppTheme.emerald50 : const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    store.storeName,
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                  ),
                ),
                if (store == cheapest)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: Text(
                      AppStrings.t(lang, 'cheapest'),
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.emerald700,
                      ),
                    ),
                  ),
                Text(
                  '$currencySymbol ${store.price.toStringAsFixed(2)}',
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
