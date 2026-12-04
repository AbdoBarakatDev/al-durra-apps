import 'package:flutter/material.dart';

import 'al_durra_theme.dart';
import 'demo_controller.dart';

/// Opens the hidden demo-controls bottom sheet.
Future<void> showDemoPanel(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => const DemoPanel(),
  );
}

/// The version label that reveals [DemoPanel] after five taps.
class VersionLabel extends StatelessWidget {
  const VersionLabel({super.key, this.style, this.alignment = TextAlign.center});

  final TextStyle? style;
  final TextAlign alignment;

  @override
  Widget build(BuildContext context) {
    final controller = DemoScope.of(context);
    final strings = controller.strings;
    final theme = Theme.of(context);

    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: () {
        if (controller.registerVersionTap()) {
          showDemoPanel(context);
        }
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        child: Text(
          strings.t('version'),
          textAlign: alignment,
          style: style ??
              theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.55),
              ),
        ),
      ),
    );
  }
}

/// Contents of the demo-controls sheet.
class DemoPanel extends StatelessWidget {
  const DemoPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = DemoScope.of(context);
    final strings = controller.strings;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Icon(Icons.tune, color: scheme.primary),
                const SizedBox(width: 10),
                Text(strings.t('demoControls'), style: theme.textTheme.titleLarge),
                const Spacer(),
                IconButton(
                  tooltip: strings.t('close'),
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
            Text(
              strings.t('demoData'),
              style: theme.textTheme.bodySmall?.copyWith(
                color: scheme.onSurface.withValues(alpha: 0.65),
              ),
            ),
            const SizedBox(height: 20),

            _SectionTitle(text: strings.t('language')),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: _ChoiceChip(
                    label: strings.t('english'),
                    selected: !controller.isArabic,
                    onTap: () => controller.setLocale(const Locale('en')),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _ChoiceChip(
                    label: strings.t('arabic'),
                    selected: controller.isArabic,
                    onTap: () => controller.setLocale(const Locale('ar')),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            _SectionTitle(text: strings.t('appearance')),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: _ChoiceChip(
                    label: strings.t('system'),
                    selected: controller.themeMode == ThemeMode.system,
                    onTap: () => controller.setThemeMode(ThemeMode.system),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _ChoiceChip(
                    label: strings.t('light'),
                    selected: controller.themeMode == ThemeMode.light,
                    onTap: () => controller.setThemeMode(ThemeMode.light),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _ChoiceChip(
                    label: strings.t('dark'),
                    selected: controller.themeMode == ThemeMode.dark,
                    onTap: () => controller.setThemeMode(ThemeMode.dark),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Divider(),
            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  controller.resetData();
                  Navigator.of(context).pop();
                  ScaffoldMessenger.maybeOf(context)?.showSnackBar(
                    SnackBar(content: Text(strings.t('demoReset'))),
                  );
                },
                icon: const Icon(Icons.restart_alt),
                label: Text(strings.t('resetDemo')),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () {
                  Navigator.of(context).pop();
                  controller.restartDemo();
                },
                icon: const Icon(Icons.play_circle_outline),
                label: Text(strings.t('restartDemo')),
              ),
            ),
            const SizedBox(height: 16),
            Center(
              child: Text(
                strings.t('version'),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: scheme.onSurface.withValues(alpha: 0.45),
                ),
              ),
            ),
            const SizedBox(height: 4),
            Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.lock_outline, size: 12, color: scheme.primary),
                  const SizedBox(width: 4),
                  Text(
                    strings.t('demoMode'),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: scheme.primary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: Theme.of(context).textTheme.titleSmall?.copyWith(
            color: Theme.of(context).colorScheme.primary,
            letterSpacing: 0.3,
          ),
    );
  }
}

class _ChoiceChip extends StatelessWidget {
  const _ChoiceChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        decoration: BoxDecoration(
          color: selected ? scheme.primary : scheme.primaryContainer,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? scheme.primary : scheme.outline,
          ),
        ),
        child: Center(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.labelLarge?.copyWith(
              color: selected ? scheme.onPrimary : scheme.onSurface,
            ),
          ),
        ),
      ),
    );
  }
}

/// A compact branded header used at the top of app screens.
class DemoBadge extends StatelessWidget {
  const DemoBadge({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = DemoScope.of(context).strings;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AlDurraColors.brandGold.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.science_outlined,
              size: 14, color: AlDurraColors.brandGold),
          const SizedBox(width: 4),
          Text(
            strings.t('demoMode'),
            style: const TextStyle(
              fontSize: 11,
              color: AlDurraColors.brandGold,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
