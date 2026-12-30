import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../routing/app_router.dart';
import '../../services/scheme_service.dart';

class _SearchEntry {
  final String title;
  final String subtitle;
  final IconData icon;
  final String route;
  final Object? arguments;

  const _SearchEntry({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.route,
    this.arguments,
  });
}

class GlobalSearchScreen extends StatefulWidget {
  const GlobalSearchScreen({super.key});

  @override
  State<GlobalSearchScreen> createState() => _GlobalSearchScreenState();
}

class _GlobalSearchScreenState extends State<GlobalSearchScreen> {
  final _queryController = TextEditingController();
  late final List<_SearchEntry> _allEntries;
  String _query = '';

  @override
  void initState() {
    super.initState();
    final schemes = SchemeService().getSampleSchemes();
    _allEntries = [
      ...schemes.map(
        (s) => _SearchEntry(
          title: s.title,
          subtitle: 'Scheme • ${s.department}',
          icon: Icons.policy_outlined,
          route: AppRoutes.schemeDetails,
          arguments: s,
        ),
      ),
      const _SearchEntry(
        title: 'Application Guide',
        subtitle: 'Service • Step-by-step checklists',
        icon: Icons.checklist_rounded,
        route: AppRoutes.applicationGuide,
      ),
      const _SearchEntry(
        title: 'Government Calendar',
        subtitle: 'Service • Opening, closing & renewal dates',
        icon: Icons.calendar_month_outlined,
        route: AppRoutes.calendar,
      ),
      const _SearchEntry(
        title: 'My Calendar Events',
        subtitle: 'Service • Personal event scheduler',
        icon: Icons.event_note_outlined,
        route: AppRoutes.personalEvents,
      ),
      const _SearchEntry(
        title: 'My Tasks',
        subtitle: 'Service • Task tracking & deadlines',
        icon: Icons.task_alt_outlined,
        route: AppRoutes.myTasks,
      ),
      const _SearchEntry(
        title: 'Favourites & Documents',
        subtitle: 'Service • Saved schemes & document checklist',
        icon: Icons.bookmark_outline,
        route: AppRoutes.favouritesDocuments,
      ),
      const _SearchEntry(
        title: 'Notifications',
        subtitle: 'Service • Deadlines & reminders',
        icon: Icons.notifications_outlined,
        route: AppRoutes.notifications,
      ),
      const _SearchEntry(
        title: 'Analytics Dashboard',
        subtitle: 'Service • Progress & summary charts',
        icon: Icons.analytics_outlined,
        route: AppRoutes.analytics,
      ),
    ];
  }

  @override
  void dispose() {
    _queryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final normalized = _query.trim().toLowerCase();
    final results = normalized.isEmpty
        ? _allEntries
        : _allEntries.where((entry) {
            return entry.title.toLowerCase().contains(normalized) ||
                entry.subtitle.toLowerCase().contains(normalized);
          }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Search Schemes & Services')),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: TextField(
                controller: _queryController,
                onChanged: (v) => setState(() => _query = v),
                decoration: InputDecoration(
                  hintText: 'Search schemes, guides, calendar, tasks...',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: _query.isEmpty
                      ? null
                      : IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            _queryController.clear();
                            setState(() => _query = '');
                          },
                        ),
                ),
              ),
            ),
            Expanded(
              child: results.isEmpty
                  ? Center(
                      child: Text(
                        'No matching schemes or services found.',
                        style: theme.textTheme.bodyMedium,
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: results.length,
                      itemBuilder: (context, index) {
                        final entry = results[index];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 10),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: AppColors.lightBlueSurface,
                              child: Icon(
                                entry.icon,
                                color: AppColors.navyBlue,
                                size: 20,
                              ),
                            ),
                            title: Text(
                              entry.title,
                              style: theme.textTheme.titleMedium,
                            ),
                            subtitle: Text(entry.subtitle),
                            trailing: const Icon(Icons.chevron_right),
                            onTap: () {
                              Navigator.of(context).pushNamed(
                                entry.route,
                                arguments: entry.arguments,
                              );
                            },
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
