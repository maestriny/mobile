import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import 'search.dart';
import 'tab_bar.dart';
import 'theme.dart';

void main() => runApp(const MainApp());

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: skyTheme,
      home: const DecoratedBox(
        decoration: BoxDecoration(gradient: skyGradient),
        child: WeatherPage(),
      ),
    );
  }
}

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  static const _tabs = <TabLabel>[
    (label: 'Currently', icon: LucideIcons.sun),
    (label: 'Today', icon: LucideIcons.clock),
    (label: 'Weekly', icon: LucideIcons.calendarDays),
  ];

  final _searchController = TextEditingController();
  String _location = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String text) => setState(() => _location = text.trim());

  void _onGeolocationPressed() {
    _searchController.clear();
    setState(() => _location = 'Geolocation');
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: _tabs.length,
      child: Scaffold(
        appBar: SearchAppBar(
          controller: _searchController,
          onChanged: _onSearchChanged,
          onGeolocationPressed: _onGeolocationPressed,
        ),
        body: SafeArea(
          child: TabBarView(
            children: [
              for (final tab in _tabs)
                TabContent(title: tab.label, location: _location),
            ],
          ),
        ),
        bottomNavigationBar: const FloatingTabBar(tabs: _tabs),
      ),
    );
  }
}

class TabContent extends StatelessWidget {
  const TabContent({super.key, required this.title, required this.location});

  final String title;
  final String location;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(
      context,
    ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800);
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            for (final text in [title, if (location.isNotEmpty) location])
              Text(text, textAlign: TextAlign.center, style: style),
          ],
        ),
      ),
    );
  }
}
