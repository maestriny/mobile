import 'package:flutter/material.dart';

import '../data/models.dart';
import '../data/weather_code.dart';
import '../widgets/weather_view.dart';

class CurrentlyView extends StatelessWidget {
  const CurrentlyView({super.key, required this.weather});

  final Weather weather;

  @override
  Widget build(BuildContext context) {
    final current = weather.current;
    return WeatherView(
      place: weather.place,
      rows: [
        ['Temperature', current.temperature.degrees],
        ['Weather', describeWeather(current.code)],
        ['Wind', '${current.windSpeed} km/h'],
      ],
    );
  }
}
