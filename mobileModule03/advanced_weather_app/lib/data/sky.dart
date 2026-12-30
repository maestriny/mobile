import 'dart:ui';

enum Sky {
  sun('Sunglasses: mandatory', 0xFF6EC1DE, 0xFFA1D7EA),
  cloudSun('The sun is playing hide and seek', 0xFF9BD0EA, 0xFFBEE0F1),
  cloud('The sun is on a break', 0xFFA8C4B8, 0xFFC6D9D1),
  fog('Who turned off the view?', 0xFFC3CAD6, 0xFFD8DDE4),
  snow('Snowman weather', 0xFFBFDDF2, 0xFFD5E9F7),
  rain('Perfect hair? Not today', 0xFF2C559B, 0xFF224279),
  storm('The sky is in a mood', 0xFF34245F, 0xFF291C4A),
  moon('Psst, look up', 0xFF25265A, 0xFF1D1E46),
  cloudMoon('The moon is shy tonight', 0xFF30386E, 0xFF252C56),
  cloudNight('The stars are on a break', 0xFF2B3160, 0xFF21264B, 'cloud'),
  fogNight('Who turned off the view?', 0xFF383E69, 0xFF2B3056, 'fog'),
  snowNight('Snowman weather', 0xFF333F78, 0xFF27305F, 'snow'),
  rainNight('Perfect hair? Not today', 0xFF263168, 0xFF1C2450, 'rain');

  const Sky(this.phrase, this._top, this._bottom, [this._icon]);

  factory Sky.of(int weatherCode, {required bool isDay}) =>
      switch (weatherCode) {
        0 || 1 => isDay ? sun : moon,
        2 => isDay ? cloudSun : cloudMoon,
        45 || 48 => isDay ? fog : fogNight,
        >= 51 && <= 67 || >= 80 && <= 82 => isDay ? rain : rainNight,
        >= 71 && <= 77 || 85 || 86 => isDay ? snow : snowNight,
        >= 95 => storm,
        _ => isDay ? cloud : cloudNight,
      };

  // no light sky is under this luminance
  static const _minLightLuminance = 0.3;

  final String phrase;
  final int _top;
  final int _bottom;
  final String? _icon;

  String get icon => _icon ?? name;

  List<Color> get colors => [Color(_top), Color(_bottom)];

  Brightness get brightness =>
      colors.first.computeLuminance() < _minLightLuminance
      ? Brightness.dark
      : Brightness.light;
}
