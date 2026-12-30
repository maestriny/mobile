import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../data/sky.dart';

class SkyIcon extends StatelessWidget {
  const SkyIcon({
    super.key,
    required this.sky,
    required this.description,
    this.width,
    this.height,
  });

  final Sky sky;
  final String description;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      'assets/illustrations/${sky.icon}.svg',
      width: width,
      height: height,
      semanticsLabel: description,
    );
  }
}
