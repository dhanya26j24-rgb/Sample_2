import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../models/scheme_model.dart';
import '../../routing/app_router.dart';

class SchemeDetailsScreen extends StatelessWidget {
  final SchemeModel scheme;

  const SchemeDetailsScreen({
    super.key,
    required this.scheme,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Scheme Details')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.navyBlue,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    scheme.department,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.lightBlueBorder,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    scheme.title,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: AppColors.white,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            _SectionCard(
              title: 'Overview',
              icon: Icons.info_outline,
              child: Text(scheme.overview, style: theme.textTheme.bodyLarge),
            ),
            _BulletSectionCard(
              title: 'Eligibility',
              icon: Icons.verified_outlined,
              items: scheme.eligibility,
            ),
            _BulletSectionCard(
              title: 'Benefits',
              icon: Icons.card_giftcard_outlined,
              items: scheme.benefits,
            ),
            _BulletSectionCard(
              title: 'Required Documents',
              icon: Icons.description_outlined,
              items: scheme.requiredDocuments,
            ),
            _BulletSectionCard(
              title: 'Application Procedures',
              icon: Icons.format_list_numbered_outlined,
              items: scheme.applicationSteps,
              numbered: true,
            ),
            _BulletSectionCard(
              title: 'Important Dates',
              icon: Icons.calendar_today_outlined,
              items: scheme.importantDates,
            ),
            _SectionCard(
              title: 'Official Link',
              icon: Icons.link_outlined,
              child: SelectableText(
                scheme.officialLink,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: AppColors.lightBlue,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
            const SizedBox(height: 8),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.of(context).pushNamed(
                  AppRoutes.applicationGuide,
                  arguments: scheme,
                );
              },
              icon: const Icon(Icons.checklist_rounded),
              label: const Text('Open Application Guide'),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Widget child;

  const _SectionCard({
    required this.title,
    required this.icon,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 20, color: AppColors.navyBlue),
                const SizedBox(width: 8),
                Text(title, style: theme.textTheme.titleMedium),
              ],
            ),
            const SizedBox(height: 10),
            child,
          ],
        ),
      ),
    );
  }
}

class _BulletSectionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<String> items;
  final bool numbered;

  const _BulletSectionCard({
    required this.title,
    required this.icon,
    required this.items,
    this.numbered = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return _SectionCard(
      title: title,
      icon: icon,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: List.generate(items.length, (index) {
          final prefix = numbered ? '${index + 1}.' : '•';
          return Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 22,
                  child: Text(
                    prefix,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.navyBlue,
                    ),
                  ),
                ),
                Expanded(
                  child: Text(items[index], style: theme.textTheme.bodyLarge),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
