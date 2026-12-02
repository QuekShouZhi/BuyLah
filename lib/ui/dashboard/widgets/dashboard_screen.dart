import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../domain/models/app_language.dart';
import '../../../domain/models/grocery_category.dart';
import '../../../domain/models/grocery_transaction.dart';
import '../../core/localization/app_strings.dart';
import '../../core/themes/app_theme.dart';
import '../../main_shell/bloc/main_shell_bloc.dart';
import '../../scanner/bloc/scanner_bloc.dart';
import '../../settings/bloc/settings_bloc.dart';
import '../bloc/dashboard_bloc.dart';
import 'manual_cash_sheet.dart';
import 'spending_chart.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  void _openScanner(BuildContext context, bool lookupMode) {
    context.read<ScannerBloc>().add(ScannerModeChanged(isLookupMode: lookupMode));
    context.read<MainShellBloc>().add(const MainShellTabSelected(MainShellTab.scanner));
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsBloc, SettingsState>(
      builder: (context, settings) {
        return BlocBuilder<DashboardBloc, DashboardState>(
          builder: (context, budget) {
            return _DashboardLayout(
              lang: settings.language,
              currencySymbol: settings.currencySymbol,
              budget: budget,
              onOpenScanner: (lookupMode) => _openScanner(context, lookupMode),
            );
          },
        );
      },
    );
  }
}

class _DashboardLayout extends StatelessWidget {
  final AppLanguage lang;
  final String currencySymbol;
  final DashboardState budget;
  final void Function(bool lookupMode) onOpenScanner;

  const _DashboardLayout({
    required this.lang,
    required this.currencySymbol,
    required this.budget,
    required this.onOpenScanner,
  });

  @override
  Widget build(BuildContext context) {
    if (!budget.isLoaded) {
      return const Center(child: CircularProgressIndicator());
    }
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
      children: [
        _buildHeroBudgetCard(),
        const SizedBox(height: 16),
        SpendingChart(
          lang: lang,
          currencySymbol: currencySymbol,
          budget: budget,
        ),
        const SizedBox(height: 16),
        _buildQuickActions(context),
        const SizedBox(height: 16),
        _buildRecentPurchasesCard(context),
      ],
    );
  }

  Widget _buildHeroBudgetCard() {
    final pct = (budget.progressRatio * 100).toStringAsFixed(1);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          colors: [AppTheme.emerald600, AppTheme.emerald700, AppTheme.teal800],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: AppTheme.emerald700.withValues(alpha: 0.28),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppStrings.t(lang, 'monthlySpending'),
                style: const TextStyle(
                  color: AppTheme.emerald100,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.8,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '$currencySymbol ${budget.monthlyBudget.toStringAsFixed(0)} ${AppStrings.t(lang, 'budget')}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                '$currencySymbol ${budget.totalSpent.toStringAsFixed(2)}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '$pct%',
                style: const TextStyle(
                  color: AppTheme.emerald200,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: budget.progressRatio,
              minHeight: 10,
              backgroundColor: Colors.black.withValues(alpha: 0.2),
              valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFFCD34D)),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '$currencySymbol ${budget.remainingBudget.toStringAsFixed(2)} ${AppStrings.t(lang, 'leftThisMonth')}',
                style: const TextStyle(
                  color: AppTheme.emerald100,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Row(
                children: [
                  const Icon(Icons.check_circle_rounded, color: Color(0xFFFDE68A), size: 15),
                  const SizedBox(width: 4),
                  Text(
                    AppStrings.t(lang, 'onTrack'),
                    style: const TextStyle(
                      color: Color(0xFFFDE68A),
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _quickActionTile(
            icon: Icons.receipt_long_rounded,
            title: AppStrings.t(lang, 'scanReceipt'),
            subtitle: AppStrings.t(lang, 'autoLog'),
            bgColor: AppTheme.emerald50,
            iconBg: AppTheme.emerald600,
            onTap: () => onOpenScanner(false),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _quickActionTile(
            icon: Icons.payments_rounded,
            title: AppStrings.t(lang, 'manualCash'),
            subtitle: AppStrings.t(lang, 'noReceipt'),
            bgColor: const Color(0xFFF0F9FF),
            iconBg: AppTheme.sky600,
            onTap: () => showManualCashSheet(context),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _quickActionTile(
            icon: Icons.search_rounded,
            title: AppStrings.t(lang, 'whatIsThis'),
            subtitle: AppStrings.t(lang, 'cameraVoice'),
            bgColor: const Color(0xFFFFFBEB),
            iconBg: AppTheme.amber500,
            onTap: () => onOpenScanner(true),
          ),
        ),
      ],
    );
  }

  Widget _quickActionTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color bgColor,
    required Color iconBg,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: iconBg.withValues(alpha: 0.18)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: iconBg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: Colors.white, size: 20),
            ),
            const SizedBox(height: 10),
            Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800),
            ),
            Text(
              subtitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: iconBg),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentPurchasesCard(BuildContext context) {
    final items = budget.filteredTransactions;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  AppStrings.t(lang, 'recentPurchases'),
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                ),
                if (budget.selectedCategoryId != null)
                  TextButton(
                    onPressed: () =>
                        context.read<DashboardBloc>().add(const DashboardCategoryFilterChanged(null)),
                    child: Text(AppStrings.t(lang, 'showAll')),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            ...items.map((tx) {
              final cat = budget.categories.firstWhere(
                    (c) => c.id == tx.categoryId,
                orElse: () => budget.categories.first,
              );
              return _transactionRow(cat, tx);
            }),
          ],
        ),
      ),
    );
  }

  Widget _transactionRow(GroceryCategory cat, GroceryTransaction tx) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: cat.color.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(12),
            ),
            alignment: Alignment.center,
            child: Text(cat.icon, style: const TextStyle(fontSize: 20)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tx.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                ),
                Text(
                  '${tx.storeName} • ${tx.dateLabel}',
                  style: const TextStyle(fontSize: 11, color: AppTheme.textSecondary),
                ),
              ],
            ),
          ),
          Text(
            '$currencySymbol ${tx.amount.toStringAsFixed(2)}',
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
          ),
        ],
      ),
    );
  }
}
