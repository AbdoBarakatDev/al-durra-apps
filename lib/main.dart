import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_al_durra/shared_al_durra.dart';

import 'data/cart_controller.dart';
import 'screens/welcome_screen.dart';

void main() => runApp(const AlDurraClientApp());

/// Customer-facing Al Durra demo app.
class AlDurraClientApp extends StatefulWidget {
  const AlDurraClientApp({super.key});

  @override
  State<AlDurraClientApp> createState() => _AlDurraClientAppState();
}

class _AlDurraClientAppState extends State<AlDurraClientApp> {
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();
  final CartController _cart = CartController();
  late final DemoController _demo;

  @override
  void initState() {
    super.initState();
    _demo = DemoController(
      onResetData: _cart.clear,
      onRestartDemo: _restartDemo,
    );
  }

  @override
  void dispose() {
    _demo.dispose();
    _cart.dispose();
    super.dispose();
  }

  void _restartDemo() {
    _cart.clear();
    _navigatorKey.currentState?.pushAndRemoveUntil(
      MaterialPageRoute<void>(builder: (_) => const WelcomeScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return DemoScope(
      controller: _demo,
      child: CartScope(
        controller: _cart,
        child: AnimatedBuilder(
          animation: _demo,
          builder: (context, _) {
            return MaterialApp(
              navigatorKey: _navigatorKey,
              title: 'Al Durra Electronics',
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
