import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../data/models.dart';
import '../data/weather_code.dart';
import '../widgets/weather_view.dart';

class TodayView extends StatelessWidget {
  const TodayView({super.key, required this.weather});

  final Weather weather;

  @override
  Widget build(BuildContext context) {
    return WeatherView(
      place: weather.place,
      rows: [
        for (final hour in weather.today)
          [
            DateFormat.Hm().format(hour.time),
            hour.temperature.degrees,
            describeWeather(hour.code),
            '${hour.windSpeed} km/h',
          ],
      ],
    );
  }
}
