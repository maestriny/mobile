import 'package:flutter/material.dart';

import '../data/models.dart';
import 'panel.dart';

class PlaceView extends StatelessWidget {
  const PlaceView({super.key, required this.place, required this.child});

  final Place place;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final insets = MediaQuery.paddingOf(context);
    return CustomScrollView(
      slivers: [
        PinnedHeaderSliver(
          child: Glass(
            child: Padding(
              padding: EdgeInsets.fromLTRB(16, insets.top + 4, 16, 8),
              child: PlaceHeader(place: place),
            ),
          ),
        ),
        SliverPadding(
          padding: EdgeInsets.fromLTRB(16, 8, 16, insets.bottom + 16),
          sliver: SliverToBoxAdapter(child: child),
        ),
      ],
    );
  }
}

class PlaceHeader extends StatelessWidget {
  const PlaceHeader({super.key, required this.place});

  final Place place;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.5,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (text, style) in [
            (
              place.name,
              textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800),
            ),
            (place.details, textTheme.titleSmall),
          ])
            Text(
              text,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: style,
            ),
        ],
      ),
    );
  }
}
