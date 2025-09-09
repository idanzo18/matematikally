import 'dart:math' as Math;
import 'dart:math';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class Dummyscreen extends StatelessWidget {
  const Dummyscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('גרפים קטנים')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            const Text('הדגמה של גרפים עם אסימפטוטות'),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _buildMiniGraph(
                  title: 'y = 1/x',
                  spots: List.generate(200, (i) {
                    final x = -10 + i * 0.1;
                    return FlSpot(x, x == 0 ? 0 : 1 / x);
                  }),
                  verticalAsymptote: 0,
                ),
                _buildMiniGraph(
                  title: 'y = tan(x)',
                  spots: List.generate(200, (i) {
                    final x = -3.14 + i * 0.03;
                    return FlSpot(x, x == 1.57 || x == -1.57 ? 0 : (tan(x)));
                  }),
                  verticalAsymptote: 1.57,
                ),
                _buildMiniGraph(
                  title: 'y = ln(x)',
                  spots: List.generate(100, (i) {
                    final x = 0.1 + i * 0.1;
                    return FlSpot(x, log(x));
                  }),
                  verticalAsymptote: 0,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMiniGraph({
    required String title,
    required List<FlSpot> spots,
    required double verticalAsymptote,
  }) {
    return Column(
      children: [
        Text(title),
        SizedBox(
          width: 150,
          height: 150,
          child: LineChart(
            LineChartData(
              minX: -10,
              maxX: 10,
              minY: -5,
              maxY: 5,
              gridData: FlGridData(show: false),
              titlesData: FlTitlesData(show: false),
              borderData: FlBorderData(show: true),
              lineBarsData: [
                LineChartBarData(
                  spots: spots,
                  isCurved: true,
                  color: Colors.blue,
                  barWidth: 2,
                ),
              ],
              extraLinesData: ExtraLinesData(
                verticalLines: [
                  VerticalLine(
                    x: verticalAsymptote,
                    color: Colors.red,
                    strokeWidth: 1,
                    dashArray: [5, 5],
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
