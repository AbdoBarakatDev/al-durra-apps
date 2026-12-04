import 'package:flutter/material.dart';
import 'package:shared_al_durra/shared_al_durra.dart';

import '../data/mock_catalog.dart';

class SupportScreen extends StatefulWidget {
  const SupportScreen({super.key});

  @override
  State<SupportScreen> createState() => _SupportScreenState();
}

class _SupportScreenState extends State<SupportScreen> {
  final TextEditingController _messageController = TextEditingController();
  final List<bool> _expanded = <bool>[false, false, false, false];

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  void _demoAction(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final strings = DemoScope.of(context).strings;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    final faqs = <List<String>>[
      <String>[strings.t('faq1Q'), strings.t('faq1A')],
      <String>[strings.t('faq2Q'), strings.t('faq2A')],
      <String>[strings.t('faq3Q'), strings.t('faq3A')],
      <String>[strings.t('faq4Q'), strings.t('faq4A')],
    ];

    return Scaffold(
      appBar: AppBar(title: Text(strings.t('support'))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        children: <Widget>[
          Text(
            strings.t('howCanWeHelp'),
            style: theme.textTheme.headlineMedium,
          ),
          const SizedBox(height: 16),
          Row(
            children: <Widget>[
              _QuickAction(
                icon: Icons.phone,
                label: strings.t('callUs'),
                onTap: () => _demoAction(context, strings.t('demoAction')),
              ),
              const SizedBox(width: 10),
              _QuickAction(
                icon: Icons.chat_bubble_outline,
                label: strings.t('whatsapp'),
                onTap: () => _demoAction(context, strings.t('demoAction')),
              ),
              const SizedBox(width: 10),
              _QuickAction(
                icon: Icons.support_agent,
                label: strings.t('chat'),
                onTap: () => _demoAction(context, strings.t('demoAction')),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              gradient: LinearGradient(
                begin: AlignmentDirectional.topStart,
                end: AlignmentDirectional.bottomEnd,
                colors: <Color>[
                  scheme.primary,
                  AlDurraColors.brandGold.withValues(alpha: 0.75),
                ],
              ),
            ),
            child: Row(
              children: <Widget>[
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: scheme.onPrimary.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(Icons.headset_mic,
                      color: scheme.onPrimary, size: 28),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        strings.t('hotline'),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: scheme.onPrimary.withValues(alpha: 0.85),
                        ),
                      ),
                      Text(
                        kHotline,
                        style: theme.textTheme.displaySmall?.copyWith(
                          color: scheme.onPrimary,
                        ),
                      ),
                      Text(
                        strings.t('workingHours'),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: scheme.onPrimary.withValues(alpha: 0.85),
                        ),
                      ),
                    ],
                  ),
                ),
                FilledButton(
                  onPressed: () => _demoAction(context, strings.t('demoAction')),
                  style: FilledButton.styleFrom(
                    backgroundColor: scheme.onPrimary,
                    foregroundColor: scheme.primary,
                    minimumSize: const Size(0, 40),
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                  ),
                  child: Text(strings.t('callUs')),
                ),
              ],
            ),
          ),
          const SizedBox(height: 26),
          Row(
            children: <Widget>[
              Text(strings.t('branches'), style: theme.textTheme.titleMedium),
              const Spacer(),
              Text(
                strings.t('branchesSubtitle'),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: scheme.onSurface.withValues(alpha: 0.55),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          for (final branch in kBranches)
            Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: scheme.surface,
                borderRadius: BorderRadius.circular(16),
                border:
                    Border.all(color: scheme.outline.withValues(alpha: 0.5)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: scheme.primaryContainer,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child:
                            Icon(Icons.storefront, color: scheme.primary),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              '${branch.name(strings)} · ${strings.t(branch.cityKey)}',
                              style: theme.textTheme.titleSmall,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              branch.address(strings),
                              style: theme.textTheme.bodySmall?.copyWith(
                                color:
                                    scheme.onSurface.withValues(alpha: 0.6),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: <Widget>[
                      Icon(Icons.phone_outlined,
                          size: 15, color: scheme.primary),
                      const SizedBox(width: 4),
                      Directionality(
                        textDirection: TextDirection.ltr,
                        child: Text(
                          branch.phone,
                          style: theme.textTheme.bodySmall,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Icon(Icons.schedule,
                          size: 15, color: scheme.primary),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          strings.t(branch.hoursKey),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodySmall,
                        ),
                      ),
                      TextButton(
                        onPressed: () =>
                            _demoAction(context, strings.t('demoAction')),
                        child: Text(strings.t('directions')),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          const SizedBox(height: 16),
          Text(strings.t('faq'), style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          for (var i = 0; i < faqs.length; i++)
            Container(
              margin: const EdgeInsets.only(bottom: 8),
              decoration: BoxDecoration(
                color: scheme.surface,
                borderRadius: BorderRadius.circular(14),
                border:
                    Border.all(color: scheme.outline.withValues(alpha: 0.5)),
              ),
              child: ExpansionTile(
                shape: const Border(),
                collapsedShape: const Border(),
                onExpansionChanged: (value) =>
                    setState(() => _expanded[i] = value),
                title: Text(
                  faqs[i][0],
                  style: theme.textTheme.titleSmall,
                ),
                childrenPadding:
                    const EdgeInsets.fromLTRB(16, 0, 16, 14),
                children: <Widget>[
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(
                      faqs[i][1],
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: scheme.onSurface.withValues(alpha: 0.7),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 18),
          Text(strings.t('sendMessage'),
              style: theme.textTheme.titleMedium),
          const SizedBox(height: 10),
          TextField(
            controller: _messageController,
            maxLines: 3,
            decoration: InputDecoration(
              hintText: strings.t('issueHint'),
              prefixIcon: const Icon(Icons.edit_outlined),
            ),
          ),
          const SizedBox(height: 10),
          FilledButton.icon(
            onPressed: () {
              _messageController.clear();
              FocusScope.of(context).unfocus();
              _demoAction(context, strings.t('messageSent'));
            },
            icon: const Icon(Icons.send),
            label: Text(strings.t('sendMessage')),
          ),
          const SizedBox(height: 24),
          const Center(child: VersionLabel()),
        ],
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  const _QuickAction({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: scheme.primaryContainer,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            children: <Widget>[
              Icon(icon, color: scheme.primary, size: 24),
              const SizedBox(height: 6),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelMedium?.copyWith(
                  color: scheme.onSurface,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
