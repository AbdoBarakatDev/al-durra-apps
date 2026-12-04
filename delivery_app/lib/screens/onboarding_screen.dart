import 'package:flutter/material.dart';
import 'package:shared_al_durra/shared_al_durra.dart';

import 'driver_home_screen.dart';

/// Four-step driver onboarding, skippable at any point.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  static const int _pageCount = 4;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goToHome() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => const DriverHomeScreen()),
    );
  }

  void _next() {
    if (_currentPage >= _pageCount - 1) {
      _goToHome();
      return;
    }
    _pageController.nextPage(
      duration: const Duration(milliseconds: 320),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final strings = DemoScope.of(context).strings;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    final pages = <_DriverOnboardingPage>[
      _DriverOnboardingPage(
        icon: Icons.two_wheeler,
        title: strings.t('welcomeDriver'),
        subtitle: strings.t('welcomeDriverSub'),
        accent: AlDurraColors.brandGold,
      ),
      _DriverOnboardingPage(
        icon: Icons.directions_car_filled_outlined,
        title: strings.t('vehicleSelection'),
        subtitle: strings.t('vehicleSub'),
        accent: const Color(0xFF2A9D8F),
      ),
      _DriverOnboardingPage(
        icon: Icons.badge_outlined,
        title: strings.t('documentUpload'),
        subtitle: strings.t('documentSub'),
        accent: const Color(0xFF457B9D),
      ),
      _DriverOnboardingPage(
        icon: Icons.power_settings_new,
        title: strings.t('goOnline'),
        subtitle: strings.t('goOnlineSub'),
        accent: const Color(0xFF8A5CF6),
      ),
    ];

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 12, 0),
              child: Row(
                children: <Widget>[
                  const DemoBadge(),
                  const Spacer(),
                  TextButton(
                    onPressed: _goToHome,
                    child: Text(strings.t('skip')),
                  ),
                ],
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: pages.length,
                onPageChanged: (index) => setState(() => _currentPage = index),
                itemBuilder: (context, index) {
                  final page = pages[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 28),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Container(
                          width: 170,
                          height: 170,
                          decoration: BoxDecoration(
                            color: page.accent.withValues(alpha: 0.12),
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Container(
                              width: 112,
                              height: 112,
                              decoration: BoxDecoration(
                                color: page.accent.withValues(alpha: 0.16),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                page.icon,
                                size: 56,
                                color: page.accent,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 38),
                        Text(
                          page.title,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.displaySmall,
                        ),
                        const SizedBox(height: 14),
                        Text(
                          page.subtitle,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyLarge?.copyWith(
                            color: scheme.onSurface.withValues(alpha: 0.65),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List<Widget>.generate(pages.length, (index) {
                final selected = index == _currentPage;
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: selected ? 26 : 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: selected
                        ? scheme.primary
                        : scheme.primary.withValues(alpha: 0.25),
                    borderRadius: BorderRadius.circular(5),
                  ),
                );
              }),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _next,
                  child: Text(
                    _currentPage == _pageCount - 1
                        ? strings.t('getStarted')
                        : strings.t('next'),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DriverOnboardingPage {
  const _DriverOnboardingPage({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.accent,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color accent;
}
