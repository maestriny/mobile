import 'dart:math';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../data/models.dart';

typedef TemperatureCurve = ({String name, Color color, List<num> values});

class TemperatureChart extends StatelessWidget {
  const TemperatureChart({
    super.key,
    required this.curves,
    required this.labels,
    this.labelInterval = 1,
  });

  final List<TemperatureCurve> curves;
  final List<String> labels;
  final double labelInterval;

  @override
  Widget build(BuildContext context) {
    const hiddenTitles = AxisTitles();
    final values = curves.expand((curve) => curve.values);
    final bottom = values.reduce(min).floor();
    final height = values.reduce(max) - bottom;
    final step = max((height / _maxSteps).ceil(), 1);
    final top = bottom + step * max((height / step).ceil(), 1);
    return MediaQuery.withNoTextScaling(
      child: LineChart(
        LineChartData(
          minY: bottom.toDouble(),
          maxY: top.toDouble(),
          baselineY: bottom.toDouble(),
          lineBarsData: [
            for (final curve in curves)
              LineChartBarData(
                color: curve.color,
                barWidth: 4,
                isCurved: true,
                isStrokeCapRound: true,
                dotData: const FlDotData(show: false),
                belowBarData: BarAreaData(
                  show: true,
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      curve.color.withValues(alpha: 0.3),
                      curve.color.withValues(alpha: 0),
                    ],
                  ),
                ),
                spots: [
                  for (final (i, value) in curve.values.indexed)
                    FlSpot(i.toDouble(), value.toDouble()),
                ],
              ),
          ],
          borderData: FlBorderData(show: false),
          gridData: const FlGridData(show: false),
          lineTouchData: const LineTouchData(enabled: false),
          titlesData: FlTitlesData(
            topTitles: hiddenTitles,
            rightTitles: hiddenTitles,
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 52,
                interval: step.toDouble(),
                getTitlesWidget: (value, meta) => SideTitleWidget(
                  meta: meta,
                  space: _labelSpace,
                  child: Text(value.degrees, style: _labelStyle),
                ),
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 48,
                interval: labelInterval,
                maxIncluded: (labels.length - 1) % labelInterval == 0,
                getTitlesWidget: (value, meta) => SideTitleWidget(
                  meta: meta,
                  space: _labelSpace,
                  child: Text(labels[value.toInt()], style: _labelStyle),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  static const _maxSteps = 4;
  static const _labelSpace = 24.0;
  static const _labelStyle = TextStyle(fontSize: 11);
}

class ChartLegend extends StatelessWidget {
  const ChartLegend({super.key, required this.curves});

  final List<TemperatureCurve> curves;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 16,
      children: [
        for (final curve in curves)
          Row(
            mainAxisSize: MainAxisSize.min,
            spacing: 4,
            children: [
              CircleAvatar(radius: 5, backgroundColor: curve.color),
              Flexible(child: Text(curve.name)),
            ],
          ),
      ],
    );
  }
}
