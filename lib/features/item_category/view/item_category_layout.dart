import 'package:material_ui/material_ui.dart';

import '../../../core/app_theme.dart';
import '../../../models/grocery_models.dart';
import 'widget/category_card_widget.dart';

class ItemCategoryLayout extends StatelessWidget {
  final AppLanguage lang;
  final String currencySymbol;
  final List<GroceryCategory> categories;
  final List<FreshnessAlert> freshnessAlerts;
  final void Function(String categoryId) onCategorySelected;

  const ItemCategoryLayout({
    super.key,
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
            return CategoryCardWidget(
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
