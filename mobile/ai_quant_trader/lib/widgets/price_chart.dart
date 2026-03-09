import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class PriceChart extends StatelessWidget {
  final List<double> prices;
  final double prediction;

  const PriceChart(this.prices, this.prediction, {super.key});

  @override
  Widget build(BuildContext context) {
    final spots = List.generate(
      prices.length,
      (i) => FlSpot(i.toDouble(), prices[i]),
    );

    final predictionSpot = FlSpot((prices.length - 1).toDouble(), prediction);

    final minPrice = prices.reduce((a, b) => a < b ? a : b);
    final maxPrice = prices.reduce((a, b) => a > b ? a : b);

    final padding = (maxPrice - minPrice) * 0.15;

    final minY = minPrice - padding;
    final maxY = maxPrice + padding;

    return SizedBox(
      height: 260,
      child: LineChart(
        LineChartData(
          minY: minY,
          maxY: maxY,

          /// Clean grid
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            getDrawingHorizontalLine: (value) {
              return FlLine(color: Colors.grey.withOpacity(.2), strokeWidth: 1);
            },
          ),

          /// Remove heavy borders
          borderData: FlBorderData(show: false),

          /// Axis styling
          titlesData: FlTitlesData(
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 42,
                interval: (maxY - minY) / 4,
                getTitlesWidget: (value, meta) {
                  return Text(
                    value.toStringAsFixed(0),
                    style: const TextStyle(fontSize: 11, color: Colors.grey),
                  );
                },
              ),
            ),

            bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),

            rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),

            topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          ),

          lineBarsData: [
            /// Price Line
            LineChartBarData(
              spots: spots,
              isCurved: true,
              color: Colors.blue,
              barWidth: 3,

              dotData: const FlDotData(show: false),

              /// Gradient area below line
              belowBarData: BarAreaData(
                show: true,
                gradient: LinearGradient(
                  colors: [
                    Colors.blue.withOpacity(.25),
                    Colors.blue.withOpacity(.05),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),

            /// Prediction Dot
            LineChartBarData(
              spots: [predictionSpot],
              isCurved: false,
              barWidth: 0,
              color: Colors.red,

              dotData: FlDotData(
                show: true,
                getDotPainter: (spot, percent, barData, index) {
                  return FlDotCirclePainter(
                    radius: 6,
                    color: Colors.red,
                    strokeWidth: 2,
                    strokeColor: Colors.white,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
