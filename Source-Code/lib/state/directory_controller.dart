import 'package:flutter/foundation.dart';

import '../data/seed_data.dart';
import '../models/directory_entry.dart';

class DirectoryController extends ChangeNotifier {
  DirectoryController({List<DirectoryEntry>? initialEntries})
      : _entries = List<DirectoryEntry>.from(
          initialEntries ?? kInitialDirectoryEntries,
        );

  final List<DirectoryEntry> _entries;
  String _searchQuery = '';
  EntryCategory? _selectedCategory;
  int _nextIdCounter = 1;

  List<DirectoryEntry> get allEntries =>
      List<DirectoryEntry>.unmodifiable(_entries);

  String get searchQuery => _searchQuery;

  EntryCategory? get selectedCategory => _selectedCategory;

  List<DirectoryEntry> get filteredEntries {
    final normalizedQuery = _searchQuery.trim().toLowerCase();
    return _entries.where((entry) {
      if (_selectedCategory != null && entry.category != _selectedCategory) {
        return false;
      }
      if (normalizedQuery.isEmpty) {
        return true;
      }
      return entry.name.toLowerCase().contains(normalizedQuery) ||
          entry.workshopCategory.toLowerCase().contains(normalizedQuery) ||
          entry.description.toLowerCase().contains(normalizedQuery) ||
          entry.location.toLowerCase().contains(normalizedQuery) ||
          entry.neighbourhood.toLowerCase().contains(normalizedQuery) ||
          entry.contactPhone.toLowerCase().contains(normalizedQuery) ||
          entry.contactEmail.toLowerCase().contains(normalizedQuery) ||
          entry.schedule.toLowerCase().contains(normalizedQuery);
    }).toList(growable: false);
  }

  List<String> get neighbourhoods {
    final values = _entries
        .map((entry) => entry.neighbourhood.trim())
        .where((name) => name.isNotEmpty)
        .toSet()
        .toList()
      ..sort();
    return List<String>.unmodifiable(values);
  }

  List<DirectoryEntry> get workshopOrganizers => _entries
      .where((entry) => entry.category == EntryCategory.workshopOrganizer)
      .toList(growable: false);

  List<DirectoryEntry> get savedEntries =>
      _entries.where((entry) => entry.isSaved).toList(growable: false);

  void setSearchQuery(String query) {
    if (_searchQuery == query) {
      return;
    }
    _searchQuery = query;
    notifyListeners();
  }

  void setSelectedCategory(EntryCategory? category) {
    if (_selectedCategory == category) {
      return;
    }
    _selectedCategory = category;
    notifyListeners();
  }

  DirectoryEntry addWorkshopOrganizer({
    required String name,
    required String workshopCategory,
    required String description,
    required String schedule,
    required String location,
    required String neighbourhood,
    required String contactPhone,
    required String contactEmail,
  }) {
    final id = 'ws-user-${_nextIdCounter++}';
    final entry = DirectoryEntry(
      id: id,
      name: name.trim(),
      category: EntryCategory.workshopOrganizer,
      workshopCategory: workshopCategory.trim(),
      description: description.trim(),
      schedule: schedule.trim(),
      location: location.trim(),
      neighbourhood: neighbourhood.trim(),
      contactPhone: contactPhone.trim(),
      contactEmail: contactEmail.trim(),
      isUserAdded: true,
    );
    _entries.insert(0, entry);
    notifyListeners();
    return entry;
  }

  void toggleSaved(String id) {
    final index = _entries.indexWhere((entry) => entry.id == id);
    if (index == -1) {
      return;
    }
    final current = _entries[index];
    _entries[index] = current.copyWith(isSaved: !current.isSaved);
    notifyListeners();
  }

  bool removeEntry(String id) {
    final index = _entries.indexWhere((entry) => entry.id == id);
    if (index == -1) {
      return false;
    }
    _entries.removeAt(index);
    notifyListeners();
    return true;
  }

  DirectoryEntry? findById(String id) {
    for (final entry in _entries) {
      if (entry.id == id) {
        return entry;
      }
    }
    return null;
  }
}
