import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../domain/models/app_language.dart';
import '../../core/localization/app_strings.dart';
import '../../core/themes/app_theme.dart';
import '../../core/ui/transaction_tile.dart';
import '../../dashboard/bloc/dashboard_bloc.dart';
import '../../settings/bloc/settings_bloc.dart';
import 'spending_chart.dart';

/// Full Donut + 6-month charts. Reads the shared [DashboardState].
class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsBloc, SettingsState>(
      builder: (context, settings) {
        return BlocBuilder<DashboardBloc, DashboardState>(
          builder: (context, budget) {
            return _AnalyticsLayout(
              lang: settings.language,
              currencySymbol: settings.currencySymbol,
              budget: budget,
            );
          },
        );
      },
    );
  }
}

class _AnalyticsLayout extends StatelessWidget {
  final AppLanguage lang;
  final String currencySymbol;
  final DashboardState budget;

  const _AnalyticsLayout({
    required this.lang,
    required this.currencySymbol,
    required this.budget,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        title: Text(
          AppStrings.t(lang, 'analytics'),
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 40),
        children: [
          SpendingChart(lang: lang, currencySymbol: currencySymbol, budget: budget),
          const SizedBox(height: 16),
          _buildPurchasesCard(context),
        ],
      ),
    );
  }

  Widget _buildPurchasesCard(BuildContext context) {
    final items = budget.filteredTransactions;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    AppStrings.t(lang, 'recentPurchases'),
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                  ),
                ),
                if (budget.selectedCategoryId != null)
                  TextButton(
                    onPressed: () => context
                        .read<DashboardBloc>()
                        .add(const DashboardCategoryFilterChanged(null)),
                    child: Text(AppStrings.t(lang, 'showAll')),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            ...items.map((tx) {
              final category = budget.categories.firstWhere(
                (c) => c.id == tx.categoryId,
                orElse: () => budget.categories.first,
              );
              return TransactionTile(
                category: category,
                transaction: tx,
                currencySymbol: currencySymbol,
              );
            }),
          ],
        ),
      ),
    );
  }
}
