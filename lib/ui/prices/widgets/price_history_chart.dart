import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';

import '../../../domain/models/price_point.dart';
import '../../core/themes/app_theme.dart';

class PriceHistoryChart extends StatelessWidget {
  final List<PricePoint> history;
  final Color lineColor;

  const PriceHistoryChart({super.key, required this.history, required this.lineColor});

  @override
  Widget build(BuildContext context) {
    if (history.length < 2) return const SizedBox(height: 40);

    final prices = history.map((p) => p.price);
    final minY = prices.reduce((a, b) => a < b ? a : b);
    final maxY = prices.reduce((a, b) => a > b ? a : b);
    final pad = (maxY - minY) * 0.2 + 0.1;

    return SizedBox(
      height: 160,
      child: LineChart(
        LineChartData(
          minY: minY - pad,
          maxY: maxY + pad,
          gridData: const FlGridData(show: false),
          borderData: FlBorderData(show: false),
          titlesData: FlTitlesData(
            leftTitles: const AxisTitles(),
            topTitles: const AxisTitles(),
            rightTitles: const AxisTitles(),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 24,
                interval: 1,
                getTitlesWidget: (value, meta) {
                  final index = value.toInt();
                  if (index < 0 || index >= history.length) return const SizedBox.shrink();
                  return Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(
                      history[index].label,
                      style: const TextStyle(fontSize: 11, color: AppTheme.textSecondary),
                    ),
                  );
                },
              ),
            ),
          ),
          lineBarsData: [
            LineChartBarData(
              spots: [
                for (var i = 0; i < history.length; i++) FlSpot(i.toDouble(), history[i].price),
              ],
              isCurved: true,
              color: lineColor,
              barWidth: 3,
              dotData: const FlDotData(),
              belowBarData: BarAreaData(show: true, color: lineColor.withValues(alpha: 0.1)),
            ),
          ],
        ),
      ),
    );
  }
}
