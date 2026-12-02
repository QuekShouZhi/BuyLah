import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../domain/models/app_language.dart';
import '../../../domain/models/freshness_alert.dart';
import '../../../domain/models/grocery_category.dart';
import '../../core/localization/app_strings.dart';
import '../../core/themes/app_theme.dart';
import '../../dashboard/bloc/dashboard_bloc.dart';
import '../../main_shell/bloc/main_shell_bloc.dart';
import '../../settings/bloc/settings_bloc.dart';
import '../bloc/item_category_bloc.dart';
import 'category_card.dart';

class ItemCategoryScreen extends StatelessWidget {
  const ItemCategoryScreen({super.key});

  void _onCategorySelected(BuildContext context, String categoryId) {
    context.read<DashboardBloc>().add(DashboardCategoryFilterChanged(categoryId));
    context.read<MainShellBloc>().add(const MainShellTabSelected(MainShellTab.dashboard));
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsBloc, SettingsState>(
      builder: (context, settings) {
        return BlocBuilder<DashboardBloc, DashboardState>(
          builder: (context, dashboard) {
            return BlocBuilder<ItemCategoryBloc, ItemCategoryState>(
              builder: (context, itemCategory) {
                return _ItemCategoryLayout(
                  lang: settings.language,
                  currencySymbol: settings.currencySymbol,
                  categories: dashboard.categories,
                  freshnessAlerts: itemCategory.freshnessAlerts,
                  onCategorySelected: (id) => _onCategorySelected(context, id),
                );
              },
            );
          },
        );
      },
    );
  }
}

class _ItemCategoryLayout extends StatelessWidget {
  final AppLanguage lang;
  final String currencySymbol;
  final List<GroceryCategory> categories;
  final List<FreshnessAlert> freshnessAlerts;
  final void Function(String categoryId) onCategorySelected;

  const _ItemCategoryLayout({
    required this.lang,
    required this.currencySymbol,
    required this.categories,
    required this.freshnessAlerts,
    required this.onCategorySelected,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
      children: [
        Text(
          AppStrings.t(lang, 'groceryCategories'),
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
        ),
        Text(
          AppStrings.t(lang, 'autoSortedSub'),
          style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary),
        ),
        const SizedBox(height: 14),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: categories.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.25,
          ),
          itemBuilder: (context, idx) {
            final cat = categories[idx];
            return CategoryCard(
              category: cat,
              lang: lang,
              currencySymbol: currencySymbol,
              onTap: () => onCategorySelected(cat.id),
            );
          },
        ),
        if (freshnessAlerts.isNotEmpty) ...[
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '⏳ ${AppStrings.t(lang, 'freshnessAlert')}',
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 10),
                  for (final alert in freshnessAlerts) ...[
                    _freshnessTile(alert),
                    const SizedBox(height: 8),
                  ],
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _freshnessTile(FreshnessAlert alert) {
    final MaterialColor color = alert.isUrgent ? Colors.red : Colors.amber;
    final days = alert.daysLeft;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.shade50,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Text(alert.icon, style: const TextStyle(fontSize: 22)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(alert.name, style: const TextStyle(fontWeight: FontWeight.w700)),
                Text(
                  'Expires in $days ${days == 1 ? 'day' : 'days'}',
                  style: TextStyle(fontSize: 11, color: color.shade700),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
