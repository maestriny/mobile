import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../data/models.dart';
import '../data/weather_code.dart';
import '../widgets/weather_view.dart';

class WeeklyView extends StatelessWidget {
  const WeeklyView({super.key, required this.weather});

  final Weather weather;

  @override
  Widget build(BuildContext context) {
    return WeatherView(
      place: weather.place,
      rows: [
        for (final day in weather.week)
          [
            DateFormat('yyyy-MM-dd').format(day.date),
            '${day.minTemperature.degrees} min',
            '${day.maxTemperature.degrees} max',
            describeWeather(day.code),
          ],
      ],
    );
  }
}
