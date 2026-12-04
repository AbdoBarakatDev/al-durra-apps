import 'package:flutter/material.dart';

import 'al_durra_theme.dart';

export 'al_durra_theme.dart';

/// Convenience facade kept for backwards compatibility with the original
/// shared package API (`AlDurraTheme.lightTheme`).
class AlDurraTheme {
  const AlDurraTheme._();

  static ThemeData get lightTheme => AlDurraThemes.lightTheme;
  static ThemeData get darkTheme => AlDurraThemes.darkTheme;
}
