import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_al_durra/shared_al_durra.dart';

import 'data/driver_controller.dart';
import 'screens/welcome_screen.dart';

void main() => runApp(const AlDurraDeliveryApp());

/// Driver-facing Al Durra Delivery demo app.
class AlDurraDeliveryApp extends StatefulWidget {
  const AlDurraDeliveryApp({super.key});

  @override
  State<AlDurraDeliveryApp> createState() => _AlDurraDeliveryAppState();
}

class _AlDurraDeliveryAppState extends State<AlDurraDeliveryApp> {
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();
  final DriverController _driver = DriverController();
  late final DemoController _demo;

  @override
  void initState() {
    super.initState();
    _demo = DemoController(
      onResetData: _driver.reset,
      onRestartDemo: _restartDemo,
    );
  }

  @override
  void dispose() {
    _demo.dispose();
    _driver.dispose();
    super.dispose();
  }

  void _restartDemo() {
    _driver.reset();
    _navigatorKey.currentState?.pushAndRemoveUntil(
      MaterialPageRoute<void>(builder: (_) => const WelcomeScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return DemoScope(
      controller: _demo,
      child: DriverScope(
        controller: _driver,
        child: AnimatedBuilder(
          animation: _demo,
          builder: (context, _) {
            return MaterialApp(
              navigatorKey: _navigatorKey,
              title: 'Al Durra Delivery',
              debugShowCheckedModeBanner: false,
              theme: AlDurraThemes.lightTheme,
              darkTheme: AlDurraThemes.darkTheme,
              themeMode: _demo.themeMode,
              locale: _demo.locale,
              supportedLocales: const <Locale>[
                Locale('en'),
                Locale('ar'),
              ],
              localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              builder: (context, child) => demoLocaleWrapper(
                controller: _demo,
                child: child ?? const SizedBox.shrink(),
              ),
              home: const WelcomeScreen(),
            );
          },
        ),
      ),
    );
  }
}
