import 'dart:convert';
import 'dart:ui';

import 'package:http/http.dart' as http;

import 'models.dart';

const _timeout = Duration(seconds: 10);
const _maxSuggestions = 5;
const _hoursPerDay = 24;
const _conditionFields = 'temperature_2m,weather_code,wind_speed_10m';

Future<List<Place>> searchPlaces(String query) async {
  if (query.trim().isEmpty) return [];
  return _get(
    'geocoding-api.open-meteo.com',
    '/v1/search',
    {
      'name': query.trim(),
      'count': '$_maxSuggestions',
      'language': PlatformDispatcher.instance.locale.languageCode,
    },
    (json) => [
      for (final place in json['results'] ?? []) Place.fromJson(place),
    ],
  );
}

Future<Place> findPlace(String query) async {
  final places = await searchPlaces(query);
  return places.isEmpty ? throw WeatherError.notFound : places.first;
}

Future<Weather> fetchWeather(Place place) => _get(
  'api.open-meteo.com',
  '/v1/forecast',
  {
    'latitude': '${place.latitude}',
    'longitude': '${place.longitude}',
    'current': _conditionFields,
    'hourly': _conditionFields,
    'daily': 'weather_code,temperature_2m_min,temperature_2m_max',
    'timezone': 'auto',
  },
  (json) => Weather(
    place: place,
    current: _conditions(json['current']),
    today: [
      for (final hour in _rows(json['hourly']).take(_hoursPerDay))
        _conditions(hour),
    ],
    week: [
      for (final day in _rows(json['daily']))
        (
          date: DateTime.parse(day['time']),
          minTemperature: day['temperature_2m_min'],
          maxTemperature: day['temperature_2m_max'],
          code: day['weather_code'],
        ),
    ],
  ),
);

// the api returns one list per field
List<Map<String, dynamic>> _rows(Map<String, dynamic> series) => [
  for (var i = 0; i < series['time'].length; i++)
    {for (final key in series.keys) key: series[key][i]},
];

Conditions _conditions(Map<String, dynamic> json) => (
  time: DateTime.parse(json['time']),
  temperature: json['temperature_2m'],
  code: json['weather_code'],
  windSpeed: json['wind_speed_10m'],
);

// an unreadable answer is as good as no answer
Future<T> _get<T>(
  String host,
  String path,
  Map<String, String> parameters,
  T Function(Map<String, dynamic> json) parse,
) async {
  try {
    final response = await http
        .get(Uri.https(host, path, parameters))
        .timeout(_timeout);
    if (response.statusCode != 200) throw WeatherError.connection;
    return parse(jsonDecode(response.body));
  } catch (_) {
    throw WeatherError.connection;
  }
}
