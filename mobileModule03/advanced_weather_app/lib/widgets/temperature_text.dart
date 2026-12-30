import 'package:flutter/material.dart';

import '../data/models.dart';

class TemperatureText extends StatelessWidget {
  const TemperatureText(this.temperature, {super.key, required this.color});

  final num temperature;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Text(
      temperature.degrees,
      style: TextStyle(color: color, fontWeight: FontWeight.w800),
    );
  }
}
