import 'package:flutter_test/flutter_test.dart';
import 'package:neighbourhood_directory/models/directory_entry.dart';
import 'package:neighbourhood_directory/state/directory_controller.dart';

void main() {
  group('DirectoryController', () {
    test('adds a new workshop organizer at the top of the directory', () {
      final controller = DirectoryController();
      final initialCount = controller.allEntries.length;

      final added = controller.addWorkshopOrganizer(
        name: 'Priya Sharma — Urban Sketchers',
        workshopCategory: 'Arts & Crafts',
        description: 'Relaxed outdoor sketching sessions around the park.',
        schedule: 'Saturdays, 4:00 PM – 6:00 PM',
        location: 'Park Pavilion, Elm Road',
        neighbourhood: 'Elm Terrace',
        contactPhone: '+91 98400 12345',
        contactEmail: 'priya.sketch@example.com',
      );

      expect(controller.allEntries.length, initialCount + 1);
      expect(controller.allEntries.first.id, added.id);
      expect(added.category, EntryCategory.workshopOrganizer);
      expect(added.neighbourhood, 'Elm Terrace');
      expect(added.contactPhone, '+91 98400 12345');
      expect(added.contactEmail, 'priya.sketch@example.com');
      expect(added.isUserAdded, isTrue);
      expect(
        controller.neighbourhoods.contains('Elm Terrace'),
        isTrue,
      );
      expect(
        controller.workshopOrganizers.any((entry) => entry.id == added.id),
        isTrue,
      );
    });

    test('filters directory entries by category and search query', () {
      final controller = DirectoryController();
      controller.addWorkshopOrganizer(
        name: 'Kavya Rao — Weekend Woodwork',
        workshopCategory: 'Woodworking & DIY',
        description: 'Introductory joinery and shelf-making workshops.',
        schedule: 'Sundays, 10:00 AM – 1:00 PM',
        location: 'Maker Shed, Cedar Lane',
        neighbourhood: 'Cedar Park',
        contactPhone: '+91 98409 88776',
        contactEmail: 'kavya.woodwork@example.com',
      );

      controller.setSelectedCategory(EntryCategory.workshopOrganizer);
      expect(
        controller.filteredEntries.every(
          (entry) => entry.category == EntryCategory.workshopOrganizer,
        ),
        isTrue,
      );

      controller.setSearchQuery('woodwork');
      expect(controller.filteredEntries.length, 1);
      expect(controller.filteredEntries.first.name, contains('Woodwork'));

      controller.setSearchQuery('cedar park');
      expect(controller.filteredEntries.length, 1);
      expect(controller.filteredEntries.first.neighbourhood, 'Cedar Park');
    });

    test('toggles saved state and removes entries', () {
      final controller = DirectoryController();
      final entry = controller.addWorkshopOrganizer(
        name: 'Rohan Das — Acoustic Jam Circle',
        workshopCategory: 'Music & Performing Arts',
        description: 'Beginner-friendly guitar and rhythm workshops.',
        schedule: 'Fridays, 6:30 PM – 8:00 PM',
        location: 'Community Hall Room A',
        neighbourhood: 'Maple Heights',
        contactPhone: '+91 98407 44321',
        contactEmail: 'rohan.jam@example.com',
      );

      expect(controller.findById(entry.id)?.isSaved, isFalse);

      controller.toggleSaved(entry.id);
      expect(controller.findById(entry.id)?.isSaved, isTrue);
      expect(
        controller.savedEntries.any((item) => item.id == entry.id),
        isTrue,
      );

      final removed = controller.removeEntry(entry.id);
      expect(removed, isTrue);
      expect(controller.findById(entry.id), isNull);
    });
  });
}
