import 'package:material_ui/material_ui.dart';

import '../../../domain/models/grocery_category.dart';

/// Compact multi-colour bar showing how spending splits across categories.
class MiniCategoryBar extends StatelessWidget {
  final List<GroceryCategory> categories;

  const MiniCategoryBar({super.key, required this.categories});

  @override
  Widget build(BuildContext context) {
    final withSpending = categories.where((c) => c.amount > 0).toList();
    if (withSpending.isEmpty) return const SizedBox(height: 8);

    return ClipRRect(
      borderRadius: BorderRadius.circular(6),
      child: SizedBox(
        height: 8,
        child: Row(
          children: [
            for (final category in withSpending)
              Expanded(
                flex: _flexFor(category.amount),
                child: Container(
                  margin: const EdgeInsets.only(right: 1.5),
                  color: category.color,
                ),
              ),
          ],
        ),
      ),
    );
  }

  int _flexFor(double amount) {
    final flex = (amount * 100).round();
    return flex < 1 ? 1 : flex;
  }
}
