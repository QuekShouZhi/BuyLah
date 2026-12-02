import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../domain/models/app_language.dart';
import '../../core/localization/app_strings.dart';
import '../../core/themes/app_theme.dart';
import '../../settings/bloc/settings_bloc.dart';
import '../bloc/prices_bloc.dart';
import 'price_product_card.dart';

class PricesScreen extends StatelessWidget {
  const PricesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsBloc, SettingsState>(
      builder: (context, settings) {
        return BlocBuilder<PricesBloc, PricesState>(
          builder: (context, prices) {
            return _PricesLayout(
              lang: settings.language,
              currencySymbol: settings.currencySymbol,
              prices: prices,
            );
          },
        );
      },
    );
  }
}

class _PricesLayout extends StatelessWidget {
  final AppLanguage lang;
  final String currencySymbol;
  final PricesState prices;

  const _PricesLayout({
    required this.lang,
    required this.currencySymbol,
    required this.prices,
  });

  @override
  Widget build(BuildContext context) {
    if (prices.status != PricesStatus.loaded) {
      return const Center(child: CircularProgressIndicator());
    }
    final bloc = context.read<PricesBloc>();
    final products = prices.visibleProducts;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
      children: [
        Text(
          AppStrings.t(lang, 'priceTracker'),
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
        ),
        Text(
          AppStrings.t(lang, 'priceTrackerSub'),
          style: const TextStyle(fontSize: 13, color: AppTheme.textSecondary),
        ),
        const SizedBox(height: 12),
        TextField(
          onChanged: (value) => bloc.add(PricesSearchChanged(value)),
          decoration: InputDecoration(
            hintText: AppStrings.t(lang, 'priceSearchHint'),
            prefixIcon: const Icon(Icons.search_rounded),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
            ),
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          children: [
            _filterChip(bloc, AppStrings.t(lang, 'filterAll'), PriceFilter.all),
            _filterChip(bloc, '↑ ${AppStrings.t(lang, 'filterUp')}', PriceFilter.up),
            _filterChip(bloc, '↓ ${AppStrings.t(lang, 'filterDown')}', PriceFilter.down),
          ],
        ),
        const SizedBox(height: 12),
        for (final product in products) ...[
          PriceProductCard(
            lang: lang,
            currencySymbol: currencySymbol,
            product: product,
            isExpanded: product.id == prices.expandedProductId,
            onTap: () => bloc.add(PricesProductToggled(product.id)),
          ),
          const SizedBox(height: 12),
        ],
      ],
    );
  }

  Widget _filterChip(PricesBloc bloc, String label, PriceFilter value) {
    return ChoiceChip(
      label: Text(label),
      selected: prices.filter == value,
      selectedColor: AppTheme.emerald100,
      onSelected: (_) => bloc.add(PricesFilterChanged(value)),
    );
  }
}
