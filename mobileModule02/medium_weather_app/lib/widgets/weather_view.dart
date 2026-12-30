import 'package:flutter/material.dart';

import '../data/models.dart';
import 'place_view.dart';

class WeatherView extends StatelessWidget {
  const WeatherView({super.key, required this.place, required this.rows});

  final Place place;
  final List<List<String>> rows;

  @override
  Widget build(BuildContext context) {
    return PlaceView(
      place: place,
      child: Table(
        defaultColumnWidth: const IntrinsicColumnWidth(),
        defaultVerticalAlignment: TableCellVerticalAlignment.middle,
        children: [
          for (final row in rows)
            TableRow(
              children: [
                for (final text in row)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(0, 8, 8, 8),
                    child: Text(text),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}
