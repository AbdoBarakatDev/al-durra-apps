import 'package:flutter/material.dart';

import 'strings.dart';

/// Holds the demo-wide preferences (language + theme) and the hidden
/// five-tap counter that reveals the demo controls.
class DemoController extends ChangeNotifier {
  DemoController({
    Locale locale = const Locale('en'),
    ThemeMode themeMode = ThemeMode.system,
    this.onResetData,
    this.onRestartDemo,
  })  : _locale = locale,
        _themeMode = themeMode;

  Locale _locale;
  ThemeMode _themeMode;
  int _versionTaps = 0;

  /// Clears mock state (carts, accepted orders...). Provided by each app.
  final VoidCallback? onResetData;

  /// Restarts the walkthrough from the splash screen. Provided by each app.
  final VoidCallback? onRestartDemo;

  Locale get locale => _locale;
  ThemeMode get themeMode => _themeMode;
  bool get isArabic => _locale.languageCode == 'ar';
  DemoStrings get strings => DemoStrings(isArabic: isArabic);

  void setLocale(Locale locale) {
    if (_locale == locale) return;
    _locale = locale;
    notifyListeners();
  }

  void toggleLanguage() {
    setLocale(Locale(isArabic ? 'en' : 'ar'));
  }

  void setThemeMode(ThemeMode mode) {
    if (_themeMode == mode) return;
    _themeMode = mode;
    notifyListeners();
  }

  /// Registers one tap on the version label. Returns true on the fifth tap.
  bool registerVersionTap() {
    _versionTaps++;
    if (_versionTaps >= 5) {
      _versionTaps = 0;
      return true;
    }
    return false;
  }

  void resetData() {
    onResetData?.call();
    notifyListeners();
  }

  void restartDemo() {
    onRestartDemo?.call();
  }
}

/// Exposes the [DemoController] to the widget tree.
class DemoScope extends InheritedNotifier<DemoController> {
  const DemoScope({
    super.key,
    required DemoController controller,
    required super.child,
  }) : super(notifier: controller);

  static DemoController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<DemoScope>();
    assert(scope != null, 'DemoScope was not found above this widget.');
    return scope!.notifier!;
  }

  static DemoController? maybeOf(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<DemoScope>()?.notifier;
  }
}

/// Builds the root `Directionality` + localization for the active language.
Widget demoLocaleWrapper({
  required DemoController controller,
  required Widget child,
}) {
  return Directionality(
    textDirection: directionFor(controller.locale),
    child: child,
  );
}
