import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../domain/models/app_language.dart';
import '../../core/localization/app_strings.dart';
import '../../core/themes/app_theme.dart';
import '../../dashboard/bloc/dashboard_bloc.dart';

class SpendingChart extends StatefulWidget {
  final AppLanguage lang;
  final String currencySymbol;
  final DashboardState budget;

  const SpendingChart({
    super.key,
    required this.lang,
    required this.currencySymbol,
    required this.budget,
  });

  @override
  State<SpendingChart> createState() => _SpendingChartState();
}

class _SpendingChartState extends State<SpendingChart> {
  bool _showTrendChart = false;

  @override
  Widget build(BuildContext context) {
    final lang = widget.lang;
    final sym = widget.currencySymbol;
    final budget = widget.budget;

    final activeCategory = budget.selectedCategoryId == null
        ? null
        : budget.categories.firstWhere((c) => c.id == budget.selectedCategoryId);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppStrings.t(lang, 'spendingBreakdown'),
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                    ),
                    Text(
                      AppStrings.t(lang, 'tapChartHint'),
                      style: const TextStyle(fontSize: 12, color: AppTheme.textSecondary),
                    ),
                  ],
                ),
                ),
                Container(
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1F5F9),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      _togglePill(
                        label: AppStrings.t(lang, 'chartCategory'),
                        selected: !_showTrendChart,
                        onTap: () => setState(() => _showTrendChart = false),
                      ),
                      _togglePill(
                        label: AppStrings.t(lang, 'chartTrend'),
                        selected: _showTrendChart,
                        onTap: () => setState(() => _showTrendChart = true),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (!_showTrendChart) ...[
              SizedBox(
                height: 210,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    PieChart(
                      PieChartData(
                        centerSpaceRadius: 64,
                        sectionsSpace: 3,
                        pieTouchData: PieTouchData(
                          touchCallback: (event, response) {
                            if (event is FlTapUpEvent && response?.touchedSection != null) {
                              final idx = response!.touchedSection!.touchedSectionIndex;
                              if (idx >= 0 && idx < budget.categories.length) {
                                context
                                    .read<DashboardBloc>()
                                    .add(DashboardCategoryFilterChanged(budget.categories[idx].id));
                              }
                            }
                          },
                        ),
                        sections: budget.categories.map((cat) {
                          final isSelected = budget.selectedCategoryId == cat.id;
                          final isDimmed = budget.selectedCategoryId != null && !isSelected;
                          return PieChartSectionData(
                            value: cat.amount,
                            color: isDimmed ? cat.color.withValues(alpha: 0.3) : cat.color,
                            radius: isSelected ? 34 : 26,
                            showTitle: false,
                          );
                        }).toList(),
                      ),
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(activeCategory?.icon ?? '🛒', style: const TextStyle(fontSize: 22)),
                        Text(
                          activeCategory?.nameFor(lang) ?? AppStrings.t(lang, 'allCategories'),
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.textSecondary,
                          ),
                        ),
                        Text(
                          '$sym ${(activeCategory?.amount ?? budget.totalSpent).toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: budget.categories.map((cat) {
                  final pct = budget.totalSpent == 0
                      ? 0
                      : ((cat.amount / budget.totalSpent) * 100).round();
                  final selected = budget.selectedCategoryId == cat.id;
                  return GestureDetector(
                    onTap: () => context.read<DashboardBloc>().add(DashboardCategoryFilterChanged(cat.id)),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                      decoration: BoxDecoration(
                        color: selected ? AppTheme.emerald50 : const Color(0xFFF8FAFC),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: selected ? AppTheme.emerald500 : const Color(0xFFE2E8F0),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 9,
                            height: 9,
                            decoration: BoxDecoration(color: cat.color, shape: BoxShape.circle),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            '${cat.nameFor(lang)} $pct%',
                            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ] else ...[
              SizedBox(
                height: 200,
                child: BarChart(
                  BarChartData(
                    gridData: const FlGridData(show: false),
                    borderData: FlBorderData(show: false),
                    titlesData: FlTitlesData(
                      leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: (val, _) {
                            final idx = val.toInt();
                            if (idx < 0 || idx >= budget.sixMonthTrend.length) {
                              return const SizedBox.shrink();
                            }
                            return Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: Text(
                                budget.sixMonthTrend[idx].monthLabel,
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: AppTheme.textSecondary,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    barGroups: budget.sixMonthTrend.asMap().entries.map((entry) {
                      final isLatest = entry.key == budget.sixMonthTrend.length - 1;
                      return BarChartGroupData(
                        x: entry.key,
                        barRods: [
                          BarChartRodData(
                            toY: entry.value.amount,
                            width: 24,
                            borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
                            color: isLatest ? AppTheme.emerald600 : const Color(0xFFCBD5E1),
                          ),
                        ],
                      );
                    }).toList(),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _togglePill({
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: selected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: selected ? AppTheme.emerald700 : AppTheme.textSecondary,
          ),
        ),
      ),
    );
  }
}
