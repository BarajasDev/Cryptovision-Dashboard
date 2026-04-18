import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:cryptovision_dashboard/domain/entities/price_point.dart';

class PriceChart extends StatelessWidget {
  final List<PricePoint> data;
  final bool isPositive;

  const PriceChart({super.key, required this.data, this.isPositive = true});

  @override
  Widget build(BuildContext context) {
    if (data.isEmpty) return const SizedBox.shrink();

    return LineChart(
      LineChartData(
        gridData: FlGridData(show: false),
        titlesData: FlTitlesData(show: false),
        borderData: FlBorderData(show: false),
        lineBarsData: [
          LineChartBarData(
            spots: data.asMap().entries.map((e) {
              return FlSpot(e.key.toDouble(), e.value.price);
            }).toList(),
            isCurved: true,
            color: isPositive ? Colors.greenAccent : Colors.redAccent,
            barWidth: 2,
            isStrokeCapRound: true,
            dotData: FlDotData(show: false),
            belowBarData: BarAreaData(
              show: true,
              color: (isPositive ? Colors.greenAccent : Colors.redAccent).withOpacity(0.1),
            ),
          ),
        ],
      ),
    );
  }
}
