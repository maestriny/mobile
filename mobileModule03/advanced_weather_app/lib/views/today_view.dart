import 'package:flutter/material.dart';

import '../data/models.dart';
import '../widgets/forecast_view.dart';
import '../widgets/hour_list.dart';

class TodayView extends StatelessWidget {
  const TodayView({super.key, required this.weather});

  final Weather weather;

  @override
  Widget build(BuildContext context) {
    final hours = weather.today;
    return ForecastView(
      place: weather.place,
      title: 'Today temperatures',
      curves: [
        (
          name: 'Temperature',
          color: Theme.of(context).colorScheme.secondary,
          values: [for (final hour in hours) hour.temperature],
        ),
      ],
      labels: [for (final hour in hours) hour.label],
      labelInterval: 6,
      list: HourList(
        // a new hour moves the list
        key: ValueKey(weather.current.time.hour),
        hours: hours,
        current: weather.current,
      ),
    );
  }
}
