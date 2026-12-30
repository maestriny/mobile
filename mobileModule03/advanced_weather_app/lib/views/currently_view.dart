import 'dart:math';

import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../data/models.dart';
import '../widgets/place_view.dart';
import '../widgets/sky_icon.dart';

class CurrentlyView extends StatelessWidget {
  const CurrentlyView({super.key, required this.weather});

  final Weather weather;

  static const _maxIconHeight = 200.0;
  static const _maxFontSize = 108.0;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final current = weather.current;
    final today = weather.week.first;
    // the screen size is the only one the keyboard does not change
    final screen = MediaQuery.sizeOf(context);
    final isWide = screen.width > screen.height;
    final icon = SkyIcon(
      sky: current.sky,
      description: current.description,
      height: (screen.height - (isWide ? 290 : 680)).clamp(72, _maxIconHeight),
    );
    final summary = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          current.description,
          style: textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        Text(current.sky.phrase, style: textTheme.titleSmall),
        Row(
          spacing: 16,
          children: [
            Flexible(
              flex: 2,
              child: FittedBox(
                child: Text(
                  current.temperature.degrees,
                  style: TextStyle(
                    fontSize: min(screen.height * 0.17, _maxFontSize),
                    fontWeight: FontWeight.w800,
                    height: 1.15,
                  ),
                ),
              ),
            ),
            Flexible(
              child: FittedBox(
                child: Text(
                  'Feels like ${current.feelsLike.degrees}\n'
                  'Max ${today.maxTemperature.degrees}\n'
                  'Min ${today.minTemperature.degrees}',
                  style: textTheme.titleSmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
    final details = Column(
      children: [
        for (final (icon, label, value) in [
          (LucideIcons.wind, 'Wind', '${current.windSpeed} km/h'),
          (LucideIcons.cloudRain, 'Precipitation', '${current.precipitation}%'),
          (LucideIcons.droplet, 'Humidity', '${current.humidity}%'),
        ])
          Detail(icon: icon, label: label, value: value),
      ],
    );
    return PlaceView(
      place: weather.place,
      child: isWide
          ? Row(
              spacing: 24,
              children: [
                for (final part in [Center(child: icon), summary, details])
                  Expanded(child: part),
              ],
            )
          : Column(
              spacing: 16,
              children: [icon, summary, const Divider(height: 0), details],
            ),
    );
  }
}

class Detail extends StatelessWidget {
  const Detail({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        spacing: 12,
        children: [
          Icon(icon, size: 20),
          Expanded(child: Text(label)),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
