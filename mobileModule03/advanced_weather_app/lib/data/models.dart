import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import 'sky.dart';

class Place {
  const Place({
    required this.name,
    this.region,
    this.country,
    required this.latitude,
    required this.longitude,
  });

  Place.fromJson(Map<String, dynamic> json)
    : name = json['name'],
      region = json['admin1'],
      country = json['country'],
      latitude = json['latitude'],
      longitude = json['longitude'];

  final String name;
  final String? region;
  final String? country;
  final num latitude;
  final num longitude;

  // some places have no region or country
  String get details =>
      [region, country].nonNulls.where((text) => text.isNotEmpty).join(', ');
}

extension Degrees on num {
  String get degrees => '${round()}°';
}

typedef Conditions = ({
  DateTime time,
  num temperature,
  num feelsLike,
  String description,
  Sky sky,
  num windSpeed,
  num precipitation,
  num humidity,
});

extension HourLabel on Conditions {
  String get label => DateFormat.Hm().format(time);
}

typedef DayForecast = ({
  DateTime date,
  num minTemperature,
  num maxTemperature,
  String description,
  Sky sky,
});

class Weather {
  const Weather({
    required this.place,
    required this.current,
    required this.today,
    required this.week,
  });

  final Place place;
  final Conditions current;
  final List<Conditions> today;
  final List<DayForecast> week;
}

enum WeatherError implements Exception {
  location(
    LucideIcons.mapPinOff,
    "We can't access your location.\n"
    'Turn it on in the settings or search for a city.',
  ),
  position(
    LucideIcons.mapPinOff,
    "We can't find where you are.\n"
    'Try again or search for a city.',
  ),
  notFound(
    LucideIcons.searchX,
    "We couldn't find this place.\n"
    'Check the spelling and try again.',
  ),
  connection(
    LucideIcons.wifiOff,
    "We can't reach the weather service.\n"
    'Check your connection and retry.',
  );

  const WeatherError(this.icon, this.message);

  final IconData icon;
  final String message;
}
