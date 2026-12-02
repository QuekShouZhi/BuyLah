import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../domain/models/app_language.dart';
import '../../analytics/widgets/analytics_screen.dart';
import '../../core/localization/app_strings.dart';
import '../../core/themes/app_theme.dart';
import '../../core/ui/transaction_tile.dart';
import '../../main_shell/bloc/main_shell_bloc.dart';
import '../../scanner/bloc/scanner_bloc.dart';
import '../../settings/bloc/settings_bloc.dart';
import '../bloc/dashboard_bloc.dart';
import 'manual_cash_sheet.dart';
import 'mini_category_bar.dart';
import 'set_budget_sheet.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  void _openScanReceipt(BuildContext context) {
    context.read<ScannerBloc>().add(const ScannerModeChanged(ScannerMode.receipt));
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
              onScanReceipt: () => _openScanReceipt(context),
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
  final VoidCallback onScanReceipt;

  const _DashboardLayout({
    required this.lang,
    required this.currencySymbol,
    required this.budget,
    required this.onScanReceipt,
  });

  @override
  Widget build(BuildContext context) {
    if (!budget.isLoaded) {
      return const Center(child: CircularProgressIndicator());
    }
    return ListView(
      // Bottom padding keeps the last card clear of the centre camera button.
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
      children: [
        _buildHeroBudgetCard(context),
        const SizedBox(height: 20),
        Text(
          AppStrings.t(lang, 'quickActions'),
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 10),
        _buildQuickActions(context),
        const SizedBox(height: 20),
        _buildRecentPurchasesCard(),
      ],
    );
  }

  void _openAnalytics(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const AnalyticsScreen()),
    );
  }

  Widget _buildHeroBudgetCard(BuildContext context) {
    final pct = (budget.progressRatio * 100).toStringAsFixed(1);
    return GestureDetector(
      onTap: () => _openAnalytics(context),
      child: Container(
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
                    '$currencySymbol ${budget.monthlyBudget.toStringAsFixed(0)} '
                    '${AppStrings.t(lang, 'budget')}',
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
                  '$currencySymbol ${budget.remainingBudget.toStringAsFixed(2)} '
                  '${AppStrings.t(lang, 'leftThisMonth')}',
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
            const SizedBox(height: 14),
            MiniCategoryBar(categories: budget.categories),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  AppStrings.t(lang, 'spendingBreakdown'),
                  style: const TextStyle(
                    color: AppTheme.emerald100,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '${AppStrings.t(lang, 'charts')} ›',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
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
            onTap: onScanReceipt,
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
            icon: Icons.savings_rounded,
            title: AppStrings.t(lang, 'setBudget'),
            subtitle: AppStrings.t(lang, 'setBudgetSub'),
            bgColor: const Color(0xFFFFFBEB),
            iconBg: AppTheme.amber500,
            onTap: () => showSetBudgetSheet(context),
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

  Widget _buildRecentPurchasesCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppStrings.t(lang, 'recentPurchases'),
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            ...budget.transactions.take(5).map((tx) {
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
