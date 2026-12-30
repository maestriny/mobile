import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../data/models.dart';
import '../widgets/forecast_view.dart';
import '../widgets/week_list.dart';

class WeeklyView extends StatelessWidget {
  const WeeklyView({super.key, required this.weather});

  final Weather weather;

  @override
  Widget build(BuildContext context) {
    final days = weather.week;
    final colors = Theme.of(context).colorScheme;
    return ForecastView(
      place: weather.place,
      title: 'Weekly temperatures',
      curves: [
        (
          name: 'Max',
          color: colors.secondary,
          values: [for (final day in days) day.maxTemperature],
        ),
        (
          name: 'Min',
          color: colors.tertiary,
          values: [for (final day in days) day.minTemperature],
        ),
      ],
      labels: [for (final day in days) DateFormat.E().format(day.date)],
      list: WeekList(days: days),
    );
  }
}
