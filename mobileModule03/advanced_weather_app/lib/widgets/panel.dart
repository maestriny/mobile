import 'package:flutter/material.dart';

// blurs what scrolls behind it
class Glass extends StatelessWidget {
  const Glass({super.key, this.radius = 0, required this.child});

  static const _blur = 16.0;

  final double radius;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: BackdropFilter(
        filterConfig: const ImageFilterConfig.blur(
          sigmaX: _blur,
          sigmaY: _blur,
          bounded: true,
        ),
        child: child,
      ),
    );
  }
}

class Panel extends StatelessWidget {
  const Panel({super.key, this.radius = 24, required this.child});

  final double radius;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Material(
      color: colors.surfaceContainer,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radius),
        side: BorderSide(color: colors.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: child,
    );
  }
}
