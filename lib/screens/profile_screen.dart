import 'package:flutter/material.dart';
import 'package:shared_al_durra/shared_al_durra.dart';

import '../data/mock_catalog.dart';
import 'support_screen.dart';

/// Customer profile + settings. Used as a tab inside [HomeScreen] when
/// [embedded] is true.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, this.embedded = false});

  final bool embedded;

  @override
  Widget build(BuildContext context) {
    final controller = DemoScope.of(context);
    final strings = controller.strings;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    final content = ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 32),
      children: <Widget>[
        Row(
          children: <Widget>[
            CircleAvatar(
              radius: 34,
              backgroundColor: scheme.primary,
              child: Text(
                strings.isArabic ? 'أ' : 'A',
                style: theme.textTheme.displaySmall?.copyWith(
                  color: scheme.onPrimary,
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    strings.t('profileName'),
                    style: theme.textTheme.titleLarge,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    strings.t('profileEmail'),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: scheme.onSurface.withValues(alpha: 0.6),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: scheme.primaryContainer,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      strings.t('memberSince'),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: scheme.primary,
                        fontSize: 10,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 22),
        Row(
          children: <Widget>[
            _StatTile(
              value: '${kDemoOrders.length}',
              label: strings.t('orders'),
              icon: Icons.receipt_long_outlined,
            ),
            const SizedBox(width: 10),
            _StatTile(
              value: '4.9',
              label: strings.t('rating'),
              icon: Icons.star_outline,
            ),
            const SizedBox(width: 10),
            _StatTile(
              value: '2',
              label: strings.t('warranty'),
              icon: Icons.verified_outlined,
            ),
          ],
        ),
        const SizedBox(height: 24),
        Text(strings.t('settings'), style: theme.textTheme.titleMedium),
        const SizedBox(height: 10),
        Container(
          decoration: BoxDecoration(
            color: scheme.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: scheme.outline.withValues(alpha: 0.5)),
          ),
          child: Column(
            children: <Widget>[
              SwitchListTile(
                secondary: const Icon(Icons.translate),
                title: Text(strings.t('language')),
                subtitle: Text(
                  controller.isArabic
                      ? strings.t('arabic')
                      : strings.t('english'),
                ),
                value: controller.isArabic,
                onChanged: (value) {
                  controller.setLocale(Locale(value ? 'ar' : 'en'));
                },
              ),
              const Divider(height: 1),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        Icon(Icons.dark_mode_outlined,
                            size: 20, color: scheme.primary),
                        const SizedBox(width: 12),
                        Text(
                          strings.t('appearance'),
                          style: theme.textTheme.titleSmall,
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    SegmentedButton<ThemeMode>(
                      showSelectedIcon: false,
                      segments: <ButtonSegment<ThemeMode>>[
                        ButtonSegment<ThemeMode>(
                          value: ThemeMode.system,
                          label: Text(strings.t('system')),
                        ),
                        ButtonSegment<ThemeMode>(
                          value: ThemeMode.light,
                          label: Text(strings.t('light')),
                        ),
                        ButtonSegment<ThemeMode>(
                          value: ThemeMode.dark,
                          label: Text(strings.t('dark')),
                        ),
                      ],
                      selected: <ThemeMode>{controller.themeMode},
                      onSelectionChanged: (selection) =>
                          controller.setThemeMode(selection.first),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        _LinkTile(
          icon: Icons.headset_mic_outlined,
          title: strings.t('contactSupport'),
          subtitle: '${strings.t('hotline')} · $kHotline',
          onTap: () => _openSupport(context),
        ),
        _LinkTile(
          icon: Icons.storefront_outlined,
          title: strings.t('branches'),
          subtitle: strings.t('branchesSubtitle'),
          onTap: () => _openSupport(context),
        ),
        _LinkTile(
          icon: Icons.info_outline,
          title: strings.t('about'),
          subtitle: strings.t('brandStory'),
          onTap: () => _showAbout(context, strings),
        ),
        _LinkTile(
          icon: Icons.logout,
          title: strings.t('logout'),
          subtitle: strings.t('demoLogoutNote'),
          onTap: () {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(content: Text(strings.t('demoLogoutNote'))),
              );
          },
        ),
        const SizedBox(height: 20),
        Text(
          strings.t('orderHistory'),
          style: theme.textTheme.titleMedium,
        ),
        const SizedBox(height: 10),
        if (kDemoOrders.isEmpty)
          Text(strings.t('noOrders'))
        else
          for (final order in kDemoOrders)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: scheme.surface,
                  borderRadius: BorderRadius.circular(14),
                  border:
                      Border.all(color: scheme.outline.withValues(alpha: 0.5)),
                ),
                child: Row(
                  children: <Widget>[
                    Icon(Icons.inventory_2_outlined, color: scheme.primary),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            '${strings.t('orderId')} ${order.id}',
                            style: theme.textTheme.titleSmall,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            order.date(strings),
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: scheme.onSurface.withValues(alpha: 0.55),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: <Widget>[
                        Text(
                          formatEgp(order.total),
                          style: theme.textTheme.titleSmall?.copyWith(
                            color: scheme.primary,
                          ),
                        ),
                        Text(
                          strings.t(order.statusKey),
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: scheme.onSurface.withValues(alpha: 0.55),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
        const SizedBox(height: 20),
        const Center(child: DemoBadge()),
        const SizedBox(height: 8),
        const Center(child: VersionLabel()),
        const SizedBox(height: 4),
        Center(
          child: Text(
            strings.t('tapFiveTimes'),
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall?.copyWith(
              color: scheme.onSurface.withValues(alpha: 0.4),
              fontSize: 10,
            ),
          ),
        ),
      ],
    );

    if (embedded) {
      return content;
    }
    return Scaffold(
      appBar: AppBar(title: Text(strings.t('profile'))),
      body: content,
    );
  }

  void _openSupport(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const SupportScreen()),
    );
  }

  void _showAbout(BuildContext context, DemoStrings strings) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(strings.t('brandStory')),
        content: Text(strings.t('brandStoryText')),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(strings.t('close')),
          ),
        ],
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.value,
    required this.label,
    required this.icon,
  });

  final String value;
  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: scheme.primaryContainer,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: <Widget>[
            Icon(icon, size: 20, color: scheme.primary),
            const SizedBox(height: 6),
            Text(
              value,
              style: theme.textTheme.titleMedium?.copyWith(
                color: scheme.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall?.copyWith(
                fontSize: 10,
                color: scheme.onSurface.withValues(alpha: 0.65),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LinkTile extends StatelessWidget {
  const _LinkTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        onTap: onTap,
        leading: Icon(icon),
        title: Text(title, style: theme.textTheme.titleSmall),
        subtitle: Text(
          subtitle,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurface.withValues(alpha: 0.55),
          ),
        ),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}
