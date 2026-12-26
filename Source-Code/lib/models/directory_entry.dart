import 'package:flutter/material.dart';

enum EntryCategory {
  workshopOrganizer,
  service,
  communityGroup,
  localBusiness,
}

extension EntryCategoryX on EntryCategory {
  String get label {
    switch (this) {
      case EntryCategory.workshopOrganizer:
        return 'Workshop Organizer';
      case EntryCategory.service:
        return 'Local Service';
      case EntryCategory.communityGroup:
        return 'Community Group';
      case EntryCategory.localBusiness:
        return 'Local Business';
    }
  }

  String get shortLabel {
    switch (this) {
      case EntryCategory.workshopOrganizer:
        return 'Workshops';
      case EntryCategory.service:
        return 'Services';
      case EntryCategory.communityGroup:
        return 'Groups';
      case EntryCategory.localBusiness:
        return 'Businesses';
    }
  }

  IconData get icon {
    switch (this) {
      case EntryCategory.workshopOrganizer:
        return Icons.handyman_outlined;
      case EntryCategory.service:
        return Icons.home_repair_service_outlined;
      case EntryCategory.communityGroup:
        return Icons.groups_outlined;
      case EntryCategory.localBusiness:
        return Icons.storefront_outlined;
    }
  }

  Color accentColor(ColorScheme scheme) {
    switch (this) {
      case EntryCategory.workshopOrganizer:
        return scheme.primary;
      case EntryCategory.service:
        return scheme.secondary;
      case EntryCategory.communityGroup:
        return scheme.tertiary;
      case EntryCategory.localBusiness:
        return scheme.error;
    }
  }
}

class DirectoryEntry {
  const DirectoryEntry({
    required this.id,
    required this.name,
    required this.category,
    required this.workshopCategory,
    required this.description,
    required this.schedule,
    required this.location,
    required this.neighbourhood,
    required this.contactPhone,
    required this.contactEmail,
    this.isSaved = false,
    this.isUserAdded = false,
  });

  final String id;
  final String name;
  final EntryCategory category;
  final String workshopCategory;
  final String description;
  final String schedule;
  final String location;
  final String neighbourhood;
  final String contactPhone;
  final String contactEmail;
  final bool isSaved;
  final bool isUserAdded;

  DirectoryEntry copyWith({
    String? id,
    String? name,
    EntryCategory? category,
    String? workshopCategory,
    String? description,
    String? schedule,
    String? location,
    String? neighbourhood,
    String? contactPhone,
    String? contactEmail,
    bool? isSaved,
    bool? isUserAdded,
  }) {
    return DirectoryEntry(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      workshopCategory: workshopCategory ?? this.workshopCategory,
      description: description ?? this.description,
      schedule: schedule ?? this.schedule,
      location: location ?? this.location,
      neighbourhood: neighbourhood ?? this.neighbourhood,
      contactPhone: contactPhone ?? this.contactPhone,
      contactEmail: contactEmail ?? this.contactEmail,
      isSaved: isSaved ?? this.isSaved,
      isUserAdded: isUserAdded ?? this.isUserAdded,
    );
  }
}
