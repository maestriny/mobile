import 'package:flutter/material.dart';

import '../data/models.dart';
import 'sky_icon.dart';
import 'temperature_text.dart';

// the whole day, opened on the current hour
class HourList extends StatefulWidget {
  const HourList({super.key, required this.hours, required this.current});

  final List<Conditions> hours;
  final Conditions current;

  @override
  State<HourList> createState() => _HourListState();
}

class _HourListState extends State<HourList> {
  final _controller = ScrollController();
  final _nowKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final now = _nowKey.currentContext?.findRenderObject();
      if (now == null) return;
      _controller.position.ensureVisible(now);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final current = widget.current;
    final now = widget.hours.indexWhere(
      (hour) => hour.time.hour == current.time.hour,
    );
    return SingleChildScrollView(
      controller: _controller,
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 16),
      child: Row(
        children: [
          for (final (i, hour) in widget.hours.indexed)
            if (i == now)
              HourColumn(key: _nowKey, label: 'Now', hour: current)
            else
              HourColumn(label: hour.label, hour: hour),
        ],
      ),
    );
  }
}

class HourColumn extends StatelessWidget {
  const HourColumn({super.key, required this.label, required this.hour});

  final String label;
  final Conditions hour;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Column(
        spacing: 4,
        children: [
          Text(label, style: theme.textTheme.titleMedium),
          SizedBox(
            height: 64,
            child: SkyIcon(
              sky: hour.sky,
              description: hour.description,
              width: 64,
            ),
          ),
          TemperatureText(hour.temperature, color: theme.colorScheme.secondary),
          Text('${hour.windSpeed} km/h'),
        ],
      ),
    );
  }
}
