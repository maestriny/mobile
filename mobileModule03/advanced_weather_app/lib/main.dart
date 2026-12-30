import 'dart:async';

import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import 'data/location.dart';
import 'data/models.dart';
import 'data/sky.dart';
import 'data/weather_api.dart';
import 'theme.dart';
import 'views/currently_view.dart';
import 'views/error_view.dart';
import 'views/today_view.dart';
import 'views/weekly_view.dart';
import 'widgets/search.dart';
import 'widgets/tab_bar.dart';

void main() => runApp(const MainApp());

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WeatherPage(),
    );
  }
}

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  static const _typingPause = Duration(milliseconds: 300);
  static const _refreshInterval = Duration(minutes: 1);
  static const _minQueryLength = 2;
  static const _tabs = [
    (label: 'Currently', icon: LucideIcons.sun, view: CurrentlyView.new),
    (label: 'Today', icon: LucideIcons.clock, view: TodayView.new),
    (label: 'Weekly', icon: LucideIcons.calendarDays, view: WeeklyView.new),
  ];

  final _searchController = TextEditingController();
  late final Timer _refreshTimer;
  late final AppLifecycleListener _lifecycleListener;
  List<Place>? _suggestions;
  Future<Place> Function() _lastSearch = locateDevice;
  Weather? _weather;
  WeatherError? _error;
  bool _isLoading = false;
  int _lastRequest = 0;

  @override
  void initState() {
    super.initState();
    _refreshTimer = Timer.periodic(_refreshInterval, (_) => _refresh());
    _lifecycleListener = AppLifecycleListener(onResume: _refresh);
    _loadWeather();
  }

  @override
  void dispose() {
    _refreshTimer.cancel();
    _lifecycleListener.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _search(Future<Place> Function() search) {
    _lastSearch = search;
    _closeSuggestions();
    _loadWeather();
  }

  Future<void> _loadWeather() async {
    final request = ++_lastRequest;
    setState(() => _isLoading = true);
    Weather? weather;
    WeatherError? error;
    try {
      weather = await fetchWeather(await _lastSearch());
    } on WeatherError catch (e) {
      error = e;
    }
    // a newer request replaces this one
    if (!mounted || request != _lastRequest) return;
    setState(() {
      _weather = weather;
      _error = error;
      _isLoading = false;
    });
  }

  // keeps the weather up to date and recovers from a lost connection
  Future<void> _refresh() async {
    if (_isLoading) return;
    final place = _weather?.place;
    if (place == null) {
      if (_error == WeatherError.connection) await _loadWeather();
      return;
    }
    final request = _lastRequest;
    try {
      final weather = await fetchWeather(place);
      if (!mounted || request != _lastRequest) return;
      setState(() {
        _weather = weather;
        _error = null;
      });
    } on WeatherError {
      // the last weather stays until the next refresh
    }
  }

  Future<void> _onSearchChanged(String text) async {
    await Future.delayed(_typingPause);
    if (!mounted || text != _searchController.text) return;
    List<Place> suggestions = [];
    WeatherError? error;
    try {
      suggestions = await searchPlaces(text);
    } on WeatherError catch (e) {
      error = e;
    }
    if (!mounted || text != _searchController.text) return;
    setState(() {
      _suggestions = error == null && text.trim().length >= _minQueryLength
          ? suggestions
          : null;
      // with loaded weather, a working search ends a previous search error
      if (error != null || (_weather != null && text.trim().isNotEmpty)) {
        _error = error;
      }
    });
  }

  void _onRetryPressed() {
    _loadWeather();
    _onSearchChanged(_searchController.text);
  }

  void _onSearchSubmitted(String text) {
    if (text.trim().isNotEmpty) _search(() => findPlace(text));
  }

  void _closeSuggestions() {
    _searchController.clear();
    setState(() => _suggestions = null);
  }

  @override
  Widget build(BuildContext context) {
    final error = _error;
    final weather = _weather;
    final sky = weather?.current.sky ?? Sky.sun;
    return Theme(
      data: skyTheme(sky.brightness),
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: sky.colors,
          ),
        ),
        child: DefaultTabController(
          length: _tabs.length,
          child: Scaffold(
            extendBody: true,
            extendBodyBehindAppBar: true,
            appBar: SearchAppBar(
              controller: _searchController,
              isLoading: _isLoading,
              onChanged: _onSearchChanged,
              onSubmitted: _onSearchSubmitted,
              onGeolocationPressed: () => _search(locateDevice),
            ),
            body: SafeArea(
              top: false,
              bottom: false,
              child: switch (_suggestions) {
                null => TabBarView(
                  children: [
                    for (final tab in _tabs)
                      if (error != null)
                        ErrorView(error: error, onRetry: _onRetryPressed)
                      else if (weather != null)
                        tab.view(
                          key: ObjectKey(weather.place),
                          weather: weather,
                        )
                      else
                        const SizedBox(),
                  ],
                ),
                [] => ErrorView(
                  error: WeatherError.notFound,
                  onRetry: _onRetryPressed,
                ),
                final places => SuggestionList(
                  places: places,
                  onSelected: (place) => _search(() async => place),
                ),
              },
            ),
            bottomNavigationBar: FloatingTabBar(
              tabs: [
                for (final tab in _tabs) (label: tab.label, icon: tab.icon),
              ],
              onTap: _closeSuggestions,
            ),
          ),
        ),
      ),
    );
  }
}
