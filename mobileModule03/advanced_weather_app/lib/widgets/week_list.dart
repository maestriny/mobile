import 'dart:math';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../data/models.dart';
import 'sky_icon.dart';
import 'temperature_text.dart';

class WeekList extends StatelessWidget {
  const WeekList({super.key, required this.days});

  final List<DayForecast> days;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final coldest = days.map((day) => day.minTemperature).reduce(min);
    final hottest = days.map((day) => day.maxTemperature).reduce(max);
    double position(num temperature) =>
        (temperature - coldest) / max(hottest - coldest, 1);
    Widget temperature(num value, Color color) => Expanded(
      flex: 2,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: TemperatureText(value, color: color),
      ),
    );
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          for (final (i, day) in days.indexed) ...[
            if (i > 0) const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                spacing: 8,
                children: [
                  Expanded(
                    flex: 2,
                    child: Text(
                      i == 0 ? 'Today' : DateFormat.E().format(day.date),
                      style: theme.textTheme.titleMedium,
                    ),
                  ),
                  SizedBox(
                    height: 44,
                    child: SkyIcon(
                      sky: day.sky,
                      description: day.description,
                      width: 44,
                    ),
                  ),
                  temperature(day.minTemperature, colors.tertiary),
                  Expanded(
                    flex: 3,
                    child: RangeBar(
                      start: position(day.minTemperature),
                      end: position(day.maxTemperature),
                    ),
                  ),
                  temperature(day.maxTemperature, colors.secondary),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// start and end go from 0, the coldest of the week, to 1, the hottest
class RangeBar extends StatelessWidget {
  const RangeBar({super.key, required this.start, required this.end});

  final double start;
  final double end;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      height: 6,
      decoration: ShapeDecoration(
        color: colors.primary.withValues(alpha: 0.15),
        shape: const StadiumBorder(),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) => Container(
          margin: EdgeInsets.only(
            left: constraints.maxWidth * start,
            right: constraints.maxWidth * (1 - end),
          ),
          decoration: ShapeDecoration(
            gradient: LinearGradient(
              colors: [colors.tertiary, colors.secondary],
            ),
            shape: const StadiumBorder(),
          ),
        ),
      ),
    );
  }
}
