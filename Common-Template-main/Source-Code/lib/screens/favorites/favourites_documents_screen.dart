import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../models/scheme_model.dart';
import '../../routing/app_router.dart';
import '../../services/scheme_service.dart';
import '../../storage/local_storage_service.dart';

class FavouritesDocumentsScreen extends StatefulWidget {
  const FavouritesDocumentsScreen({super.key});

  @override
  State<FavouritesDocumentsScreen> createState() =>
      _FavouritesDocumentsScreenState();
}

class _FavouritesDocumentsScreenState extends State<FavouritesDocumentsScreen> {
  static const String _favKey = 'scheduva_favourite_schemes';
  static const String _docsCheckedKey = 'scheduva_checked_documents';
  static const String _docsListKey = 'scheduva_documents_list';

  final _storage = LocalStorageService();
  final List<SchemeModel> _schemes = SchemeService().getSampleSchemes();

  Set<String> _favouriteIds = {};
  List<String> _documents = [
    'Aadhaar / Government Photo ID',
    'Latest Academic Marksheet',
    'Income Certificate',
    'Bank Passbook Copy',
    'Passport-Size Photograph',
    'Address Proof',
  ];
  Set<String> _checkedDocuments = {};
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final favs = await _storage.readStringList(_favKey);
    final savedDocs = await _storage.readStringList(_docsListKey);
    final checked = await _storage.readStringList(_docsCheckedKey);
    if (!mounted) return;
    setState(() {
      _favouriteIds = favs.toSet();
      if (savedDocs.isNotEmpty) _documents = savedDocs;
      _checkedDocuments = checked.toSet();
      _isLoading = false;
    });
  }

  Future<void> _toggleFavourite(String id) async {
    setState(() {
      if (_favouriteIds.contains(id)) {
        _favouriteIds.remove(id);
      } else {
        _favouriteIds.add(id);
      }
    });
    await _storage.writeStringList(_favKey, _favouriteIds.toList());
  }

  Future<void> _toggleDocument(String doc) async {
    setState(() {
      if (_checkedDocuments.contains(doc)) {
        _checkedDocuments.remove(doc);
      } else {
        _checkedDocuments.add(doc);
      }
    });
    await _storage.writeStringList(_docsCheckedKey, _checkedDocuments.toList());
  }

  Future<void> _addDocumentDialog() async {
    final ctrl = TextEditingController();
    final added = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Document'),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          decoration: const InputDecoration(
            labelText: 'Document name',
            hintText: 'e.g., Caste Certificate',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(ctrl.text.trim()),
            child: const Text('Add'),
          ),
        ],
      ),
    );
    ctrl.dispose();

    if (added == null || added.isEmpty || _documents.contains(added)) return;
    setState(() => _documents = [..._documents, added]);
    await _storage.writeStringList(_docsListKey, _documents);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final completedDocs = _documents
        .where((d) => _checkedDocuments.contains(d))
        .length;
    final progress = _documents.isEmpty
        ? 0.0
        : completedDocs / _documents.length;

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Favourites & Documents'),
          bottom: const TabBar(
            indicatorColor: AppColors.lightBlue,
            labelColor: AppColors.white,
            unselectedLabelColor: AppColors.lightBlueBorder,
            tabs: [
              Tab(icon: Icon(Icons.bookmark_outline), text: 'Favourites'),
              Tab(icon: Icon(Icons.folder_outlined), text: 'Documents'),
            ],
          ),
        ),
        body: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : TabBarView(
                children: [
                  ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _schemes.length,
                    itemBuilder: (context, index) {
                      final scheme = _schemes[index];
                      final isFav = _favouriteIds.contains(scheme.id);
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: ListTile(
                          title: Text(
                            scheme.title,
                            style: theme.textTheme.titleMedium,
                          ),
                          subtitle: Text(scheme.department),
                          onTap: () {
                            Navigator.of(context).pushNamed(
                              AppRoutes.schemeDetails,
                              arguments: scheme,
                            );
                          },
                          trailing: IconButton(
                            icon: Icon(
                              isFav ? Icons.bookmark : Icons.bookmark_border,
                              color: isFav
                                  ? AppColors.navyBlue
                                  : AppColors.textSecondary,
                            ),
                            tooltip: isFav
                                ? 'Remove from favourites'
                                : 'Save to favourites',
                            onPressed: () => _toggleFavourite(scheme.id),
                          ),
                        ),
                      );
                    },
                  ),
                  ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      Card(
                        margin: const EdgeInsets.only(bottom: 16),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Document Readiness',
                                    style: theme.textTheme.titleMedium,
                                  ),
                                  Text(
                                    '$completedDocs / ${_documents.length}',
                                    style: theme.textTheme.titleMedium
                                        ?.copyWith(color: AppColors.navyBlue),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(6),
                                child: LinearProgressIndicator(
                                  value: progress,
                                  minHeight: 8,
                                  backgroundColor: AppColors.lightBlueSurface,
                                  color: progress == 1.0
                                      ? const Color(0xFF1E8E3E)
                                      : AppColors.navyBlue,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      ..._documents.map((doc) {
                        final checked = _checkedDocuments.contains(doc);
                        return Card(
                          margin: const EdgeInsets.only(bottom: 8),
                          child: CheckboxListTile(
                            value: checked,
                            onChanged: (_) => _toggleDocument(doc),
                            controlAffinity: ListTileControlAffinity.leading,
                            title: Text(
                              doc,
                              style: theme.textTheme.bodyLarge?.copyWith(
                                decoration: checked
                                    ? TextDecoration.lineThrough
                                    : null,
                                color: checked
                                    ? AppColors.textSecondary
                                    : AppColors.textPrimary,
                              ),
                            ),
                          ),
                        );
                      }),
                      const SizedBox(height: 8),
                      OutlinedButton.icon(
                        onPressed: _addDocumentDialog,
                        icon: const Icon(Icons.add),
                        label: const Text('Add Custom Document'),
                      ),
                    ],
                  ),
                ],
              ),
      ),
    );
  }
}
