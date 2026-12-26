import 'package:flutter/material.dart';

import '../models/directory_entry.dart';
import '../state/directory_controller.dart';
import '../widgets/entry_card.dart';
import 'entry_detail_screen.dart';

class DirectoryScreen extends StatefulWidget {
  const DirectoryScreen({
    super.key,
    required this.controller,
    required this.title,
    required this.workshopsOnly,
  });

  final DirectoryController controller;
  final String title;
  final bool workshopsOnly;

  @override
  State<DirectoryScreen> createState() => _DirectoryScreenState();
}

class _DirectoryScreenState extends State<DirectoryScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _localQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<DirectoryEntry> _computeEntries() {
    if (!widget.workshopsOnly) {
      return widget.controller.filteredEntries;
    }
    final normalized = _localQuery.trim().toLowerCase();
    return widget.controller.workshopOrganizers.where((entry) {
      if (normalized.isEmpty) {
        return true;
      }
      return entry.name.toLowerCase().contains(normalized) ||
          entry.workshopCategory.toLowerCase().contains(normalized) ||
          entry.description.toLowerCase().contains(normalized) ||
          entry.location.toLowerCase().contains(normalized) ||
          entry.neighbourhood.toLowerCase().contains(normalized) ||
          entry.contactPhone.toLowerCase().contains(normalized) ||
          entry.contactEmail.toLowerCase().contains(normalized) ||
          entry.schedule.toLowerCase().contains(normalized);
    }).toList(growable: false);
  }

  void _openDetails(DirectoryEntry entry) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => EntryDetailScreen(
          controller: widget.controller,
          entryId: entry.id,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return ListenableBuilder(
      listenable: widget.controller,
      builder: (context, _) {
        final entries = _computeEntries();
        final selectedCategory = widget.controller.selectedCategory;

        return SafeArea(
          child: CustomScrollView(
            slivers: <Widget>[
              SliverAppBar(
                floating: true,
                snap: true,
                title: Text(
                  widget.title,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (value) {
                      if (widget.workshopsOnly) {
                        setState(() {
                          _localQuery = value;
                        });
                      } else {
                        widget.controller.setSearchQuery(value);
                      }
                    },
                    decoration: InputDecoration(
                      hintText: widget.workshopsOnly
                          ? 'Search name, contact, or neighbourhood...'
                          : 'Search directory entries or neighbourhoods...',
                      prefixIcon: const Icon(Icons.search_rounded),
                      suffixIcon: _searchController.text.isNotEmpty
                          ? IconButton(
                              tooltip: 'Clear search',
                              icon: const Icon(Icons.close_rounded),
                              onPressed: () {
                                _searchController.clear();
                                if (widget.workshopsOnly) {
                                  setState(() {
                                    _localQuery = '';
                                  });
                                } else {
                                  widget.controller.setSearchQuery('');
                                }
                              },
                            )
                          : null,
                    ),
                  ),
                ),
              ),
              if (!widget.workshopsOnly)
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: 48,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      children: <Widget>[
                        Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: FilterChip(
                            label: const Text('All'),
                            selected: selectedCategory == null,
                            onSelected: (_) {
                              widget.controller.setSelectedCategory(null);
                            },
                          ),
                        ),
                        ...EntryCategory.values.map((category) {
                          return Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: FilterChip(
                              avatar: Icon(category.icon, size: 16),
                              label: Text(category.shortLabel),
                              selected: selectedCategory == category,
                              onSelected: (isSelected) {
                                widget.controller.setSelectedCategory(
                                  isSelected ? category : null,
                                );
                              },
                            ),
                          );
                        }),
                      ],
                    ),
                  ),
                ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                  child: Text(
                    entries.length == 1
                        ? '1 listing'
                        : '${entries.length} listings',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ),
              if (entries.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(32),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          Icon(
                            Icons.search_off_rounded,
                            size: 48,
                            color: scheme.onSurfaceVariant,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'No matching listings',
                            style: theme.textTheme.titleMedium,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            widget.workshopsOnly
                                ? 'Try a different search or tap "Add Organizer" to list a new workshop.'
                                : 'Try clearing your search or switching category filters.',
                            textAlign: TextAlign.center,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.only(bottom: 96),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final entry = entries[index];
                        return EntryCard(
                          entry: entry,
                          onTap: () => _openDetails(entry),
                          onToggleSaved: () {
                            widget.controller.toggleSaved(entry.id);
                          },
                        );
                      },
                      childCount: entries.length,
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
