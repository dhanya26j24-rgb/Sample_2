import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../models/scheme_model.dart';

class ApplicationGuideScreen extends StatefulWidget {
  final SchemeModel scheme;

  const ApplicationGuideScreen({super.key, required this.scheme});

  @override
  State<ApplicationGuideScreen> createState() => _ApplicationGuideScreenState();
}

class _ApplicationGuideScreenState extends State<ApplicationGuideScreen> {
  final Set<String> _completedKeys = {};

  int get _totalItems =>
      widget.scheme.eligibility.length +
      widget.scheme.requiredDocuments.length +
      widget.scheme.applicationSteps.length;

  void _toggle(String key) {
    setState(() {
      if (_completedKeys.contains(key)) {
        _completedKeys.remove(key);
      } else {
        _completedKeys.add(key);
      }
    });
  }

  void _resetAll() {
    setState(() => _completedKeys.clear());
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final completed = _completedKeys.length;
    final progress = _totalItems == 0 ? 0.0 : completed / _totalItems;
    final allDone = _totalItems > 0 && completed == _totalItems;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Application Guide'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Reset checklist',
            onPressed: _completedKeys.isEmpty ? null : _resetAll,
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: allDone
                    ? const Color(0xFFE6F4EA)
                    : AppColors.lightBlueSurface,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: allDone
                      ? const Color(0xFF81C995)
                      : AppColors.lightBlueBorder,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.scheme.title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: AppColors.navyBlue,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    allDone
                        ? 'All checklist items complete! You are ready to apply.'
                        : '$completed of $_totalItems items completed',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 8,
                      backgroundColor: AppColors.white,
                      color: allDone
                          ? const Color(0xFF1E8E3E)
                          : AppColors.navyBlue,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            _ChecklistSection(
              title: '1. Verify Eligibility',
              prefix: 'elig',
              items: widget.scheme.eligibility,
              completedKeys: _completedKeys,
              onToggle: _toggle,
            ),
            _ChecklistSection(
              title: '2. Gather Required Documents',
              prefix: 'doc',
              items: widget.scheme.requiredDocuments,
              completedKeys: _completedKeys,
              onToggle: _toggle,
            ),
            _ChecklistSection(
              title: '3. Application Steps',
              prefix: 'step',
              items: widget.scheme.applicationSteps,
              completedKeys: _completedKeys,
              onToggle: _toggle,
              numbered: true,
            ),
          ],
        ),
      ),
    );
  }
}

class _ChecklistSection extends StatelessWidget {
  final String title;
  final String prefix;
  final List<String> items;
  final Set<String> completedKeys;
  final ValueChanged<String> onToggle;
  final bool numbered;

  const _ChecklistSection({
    required this.title,
    required this.prefix,
    required this.items,
    required this.completedKeys,
    required this.onToggle,
    this.numbered = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              child: Text(title, style: theme.textTheme.titleMedium),
            ),
            const Divider(height: 12),
            ...List.generate(items.length, (index) {
              final key = '$prefix-$index';
              final checked = completedKeys.contains(key);
              final label = numbered
                  ? '${index + 1}. ${items[index]}'
                  : items[index];
              return CheckboxListTile(
                value: checked,
                onChanged: (_) => onToggle(key),
                controlAffinity: ListTileControlAffinity.leading,
                contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                title: Text(
                  label,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    decoration: checked ? TextDecoration.lineThrough : null,
                    color: checked
                        ? AppColors.textSecondary
                        : AppColors.textPrimary,
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
