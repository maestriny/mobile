import 'package:flutter/material.dart';

import '../data/models.dart';
import 'panel.dart';
import 'place_view.dart';
import 'temperature_chart.dart';

class ForecastView extends StatelessWidget {
  const ForecastView({
    super.key,
    required this.place,
    required this.title,
    required this.curves,
    required this.labels,
    this.labelInterval = 1,
    required this.list,
  });

  final Place place;
  final String title;
  final List<TemperatureCurve> curves;
  final List<String> labels;
  final double labelInterval;
  final Widget list;

  @override
  Widget build(BuildContext context) {
    return PlaceView(
      place: place,
      child: Column(
        spacing: 16,
        children: [
          Panel(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                spacing: 16,
                children: [
                  Text(title, style: Theme.of(context).textTheme.titleMedium),
                  Container(
                    height: 240,
                    padding: const EdgeInsets.only(right: 12),
                    child: TemperatureChart(
                      curves: curves,
                      labels: labels,
                      labelInterval: labelInterval,
                    ),
                  ),
                  if (curves.length > 1) ChartLegend(curves: curves),
                ],
              ),
            ),
          ),
          Panel(child: list),
        ],
      ),
    );
  }
}
