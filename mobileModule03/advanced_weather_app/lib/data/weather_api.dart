import 'dart:convert';
import 'dart:ui';

import 'package:http/http.dart' as http;

import 'models.dart';
import 'sky.dart';
import 'weather_code.dart';

const _timeout = Duration(seconds: 10);
const _maxSuggestions = 5;
const _hoursPerDay = 24;
const _conditionFields =
    'temperature_2m,apparent_temperature,weather_code,is_day,wind_speed_10m,'
    'precipitation_probability,relative_humidity_2m';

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
          description: describeWeather(day['weather_code']),
          sky: Sky.of(day['weather_code'], isDay: true),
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
  feelsLike: json['apparent_temperature'],
  description: describeWeather(json['weather_code']),
  sky: Sky.of(json['weather_code'], isDay: json['is_day'] == 1),
  windSpeed: json['wind_speed_10m'],
  precipitation: json['precipitation_probability'],
  humidity: json['relative_humidity_2m'],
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
