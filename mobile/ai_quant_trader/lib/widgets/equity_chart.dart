import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class EquityChart extends StatelessWidget {
  final List<double> equity;

  const EquityChart(this.equity, {super.key});

  @override
  Widget build(BuildContext context) {
    final spots = List.generate(
      equity.length,
      (i) => FlSpot(i.toDouble(), equity[i]),
    );

    final minVal = equity.reduce((a, b) => a < b ? a : b);
    final maxVal = equity.reduce((a, b) => a > b ? a : b);

    final padding = (maxVal - minVal) * 0.15;

    return SizedBox(
      height: 250,
      child: LineChart(
        LineChartData(
          minY: minVal - padding,
          maxY: maxVal + padding,

          /// Softer grid
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            getDrawingHorizontalLine: (value) {
              return FlLine(color: Colors.grey.withOpacity(.2), strokeWidth: 1);
            },
          ),

          /// Remove border
          borderData: FlBorderData(show: false),

          titlesData: FlTitlesData(
            bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),

            topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),

            rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),

            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 40,
                interval: (maxVal - minVal) / 4,
                getTitlesWidget: (value, meta) {
                  return Text(
                    value.toStringAsFixed(2),
                    style: const TextStyle(fontSize: 11, color: Colors.grey),
                  );
                },
              ),
            ),
          ),

          lineBarsData: [
            /// Equity curve
            LineChartBarData(
              spots: spots,
              isCurved: true,
              barWidth: 3,
              color: Colors.teal,

              dotData: const FlDotData(show: false),

              /// Gradient area under chart
              belowBarData: BarAreaData(
                show: true,
                gradient: LinearGradient(
                  colors: [
                    Colors.teal.withOpacity(.25),
                    Colors.teal.withOpacity(.05),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
