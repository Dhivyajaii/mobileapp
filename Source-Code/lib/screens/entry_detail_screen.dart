import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/directory_entry.dart';
import '../state/directory_controller.dart';

class EntryDetailScreen extends StatelessWidget {
  const EntryDetailScreen({
    super.key,
    required this.controller,
    required this.entryId,
  });

  final DirectoryController controller;
  final String entryId;

  Future<void> _copyToClipboard(
    BuildContext context,
    String label,
    String value,
  ) async {
    await Clipboard.setData(ClipboardData(text: value));
    if (!context.mounted) {
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$label copied to clipboard'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Future<void> _confirmDelete(
    BuildContext context,
    DirectoryEntry entry,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Remove listing?'),
        content: Text(
          'Remove "${entry.name}" from the neighbourhood directory?',
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Remove'),
          ),
        ],
      ),
    );

    if (confirmed != true) {
      return;
    }
    controller.removeEntry(entry.id);
    if (!context.mounted) {
      return;
    }
    Navigator.of(context).pop();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Removed "${entry.name}".'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final entry = controller.findById(entryId);
        if (entry == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('Listing Details')),
            body: const Center(child: Text('This listing is no longer available.')),
          );
        }

        final accent = entry.category.accentColor(scheme);

        return Scaffold(
          appBar: AppBar(
            title: Text(entry.category.label),
            actions: <Widget>[
              IconButton(
                tooltip: entry.isSaved ? 'Remove bookmark' : 'Save entry',
                onPressed: () => controller.toggleSaved(entry.id),
                icon: Icon(
                  entry.isSaved
                      ? Icons.bookmark_rounded
                      : Icons.bookmark_border_rounded,
                  color: entry.isSaved ? scheme.primary : null,
                ),
              ),
              if (entry.isUserAdded)
                IconButton(
                  tooltip: 'Remove listing',
                  onPressed: () => _confirmDelete(context, entry),
                  icon: const Icon(Icons.delete_outline_rounded),
                ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(20),
            children: <Widget>[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: accent.withAlpha(32),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Icon(entry.category.icon, size: 30, color: accent),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          entry.name,
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          children: <Widget>[
                            Chip(
                              avatar: Icon(entry.category.icon, size: 16),
                              label: Text(entry.category.label),
                              visualDensity: VisualDensity.compact,
                            ),
                            Chip(
                              label: Text(entry.workshopCategory),
                              visualDensity: VisualDensity.compact,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Text(
                'About',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                entry.description,
                style: theme.textTheme.bodyLarge?.copyWith(height: 1.5),
              ),
              const SizedBox(height: 24),
              Text(
                'Neighbourhood, Schedule & Location',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Card(
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(color: scheme.outlineVariant.withAlpha(140)),
                ),
                child: Column(
                  children: <Widget>[
                    ListTile(
                      leading: const Icon(Icons.map_outlined),
                      title: const Text('Neighbourhood'),
                      subtitle: Text(entry.neighbourhood),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.schedule_outlined),
                      title: const Text('Schedule'),
                      subtitle: Text(entry.schedule),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.location_on_outlined),
                      title: const Text('Location'),
                      subtitle: Text(entry.location),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Contact',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Card(
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(color: scheme.outlineVariant.withAlpha(140)),
                ),
                child: Column(
                  children: <Widget>[
                    ListTile(
                      leading: const Icon(Icons.phone_outlined),
                      title: const Text('Phone'),
                      subtitle: Text(entry.contactPhone),
                      trailing: IconButton(
                        tooltip: 'Copy phone number',
                        icon: const Icon(Icons.copy_rounded),
                        onPressed: () => _copyToClipboard(
                          context,
                          'Phone number',
                          entry.contactPhone,
                        ),
                      ),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.email_outlined),
                      title: const Text('Email'),
                      subtitle: Text(entry.contactEmail),
                      trailing: IconButton(
                        tooltip: 'Copy email',
                        icon: const Icon(Icons.copy_rounded),
                        onPressed: () => _copyToClipboard(
                          context,
                          'Email address',
                          entry.contactEmail,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
