import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/services/analytics_service.dart';
import '../../core/theme/spacing.dart';
import 'app_text.dart';

enum ChartType { line, bar, pie }

class AppChart extends StatelessWidget {
  final String title;
  final List<ChartDataPoint> data;
  final ChartType type;
  final Color? color;
  final double height;

  const AppChart({
    super.key,
    required this.title,
    required this.data,
    this.type = ChartType.line,
    this.color,
    this.height = 220,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          title,
          isTitleMedium: true,
          fontWeight: FontWeight.bold,
        ),
        const SizedBox(height: AppSpacing.lg),
        SizedBox(
          height: height,
          child: data.isEmpty
              ? const Center(child: AppText('No data available', isBodyMedium: true))
              : type == ChartType.pie
                  ? _buildPieChart()
                  : type == ChartType.bar
                      ? _buildBarChart()
                      : _buildLineChart(),
        ),
      ],
    );
  }

  Widget _buildLineChart() {
    final chartColor = color ?? AppColors.primary;
    return LineChart(
      LineChartData(
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          getDrawingHorizontalLine: (value) => FlLine(
            color: AppColors.border.withValues(alpha: 0.5),
            strokeWidth: 1,
          ),
        ),
        titlesData: FlTitlesData(
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 28,
              getTitlesWidget: (value, meta) {
                final idx = value.toInt();
                if (idx < 0 || idx >= data.length) return const SizedBox.shrink();
                return Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: AppText(
                    data[idx].label,
                    isBodySmall: true,
                    fontSize: 10,
                  ),
                );
              },
            ),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 40,
              getTitlesWidget: (value, meta) => AppText(
                value.toInt().toString(),
                isBodySmall: true,
                fontSize: 10,
              ),
            ),
          ),
          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        ),
        borderData: FlBorderData(show: false),
        lineBarsData: [
          LineChartBarData(
            spots: data.asMap().entries.map((e) {
              return FlSpot(e.key.toDouble(), e.value.value);
            }).toList(),
            isCurved: true,
            color: chartColor,
            barWidth: 3,
            dotData: const FlDotData(show: true),
            belowBarData: BarAreaData(
              show: true,
              color: chartColor.withValues(alpha: 0.1),
            ),
          ),
        ],
        lineTouchData: LineTouchData(
          touchTooltipData: LineTouchTooltipData(
            getTooltipItems: (spots) => spots.map((spot) {
              return LineTooltipItem(
                '\$${spot.y.toStringAsFixed(2)}',
                TextStyle(color: chartColor, fontWeight: FontWeight.bold),
              );
            }).toList(),
          ),
        ),
      ),
      duration: const Duration(milliseconds: 300),
    );
  }

  Widget _buildBarChart() {
    final chartColor = color ?? AppColors.secondary;
    return BarChart(
      BarChartData(
        alignment: BarChartAlignment.spaceAround,
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          getDrawingHorizontalLine: (value) => FlLine(
            color: AppColors.border.withValues(alpha: 0.5),
            strokeWidth: 1,
          ),
        ),
        titlesData: FlTitlesData(
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 28,
              getTitlesWidget: (value, meta) {
                final idx = value.toInt();
                if (idx < 0 || idx >= data.length) return const SizedBox.shrink();
                return AppText(data[idx].label, isBodySmall: true, fontSize: 10);
              },
            ),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 40,
              getTitlesWidget: (value, meta) => AppText(
                value.toInt().toString(),
                isBodySmall: true,
                fontSize: 10,
              ),
            ),
          ),
          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        ),
        borderData: FlBorderData(show: false),
        barGroups: data.asMap().entries.map((e) {
          return BarChartGroupData(
            x: e.key,
            barRods: [
              BarChartRodData(
                toY: e.value.value,
                color: chartColor,
                width: 16,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
              ),
            ],
          );
        }).toList(),
      ),
      duration: const Duration(milliseconds: 300),
    );
  }

  Widget _buildPieChart() {
    final colors = [
      AppColors.primary,
      AppColors.secondary,
      AppColors.success,
      AppColors.warning,
      AppColors.error,
    ];
    return PieChart(
      PieChartData(
        sectionsSpace: 2,
        centerSpaceRadius: 40,
        sections: data.asMap().entries.map((e) {
          final total = data.fold(0.0, (sum, d) => sum + d.value);
          final percent = total > 0 ? (e.value.value / total) * 100 : 0.0;
          return PieChartSectionData(
            value: e.value.value,
            title: '${percent.toStringAsFixed(0)}%',
            color: colors[e.key % colors.length],
            radius: 60,
            titleStyle: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          );
        }).toList(),
      ),
      duration: const Duration(milliseconds: 300),
    );
  }
}
