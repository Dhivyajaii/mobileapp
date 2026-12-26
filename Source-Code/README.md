# Neighbourhood Directory (`Source-Code/`)

A Material 3 Flutter application for browsing the neighbourhood directory and adding new **Workshop Organizers**.

## Features

- **Directory tab**: Browse all local listings (Workshop Organizers, Local Services, Community Groups, Local Businesses) with live search and category filter chips.
- **Workshops tab**: Dedicated view for Workshop Organizers with instant search.
- **Add Workshop Organizer form**: Record an organizer's name, workshop category, description, neighbourhood, location/venue, schedule, and contact details (phone and email) with form validation and immediate directory updates.
- **Listing Details screen**: View full organizer details, copy phone/email to clipboard, bookmark entries, and remove user-added listings.
- **Saved tab**: Quick access to bookmarked entries.
- **Material 3 light & dark theme** following system preference.

## Structure

```text
lib/
  main.dart
  data/seed_data.dart
  models/directory_entry.dart
  screens/
    add_organizer_screen.dart
    directory_screen.dart
    entry_detail_screen.dart
    home_shell.dart
    saved_screen.dart
  state/directory_controller.dart
  theme/app_theme.dart
  widgets/entry_card.dart
test/
  directory_controller_test.dart
```

## Running the App

If platform runner folders (`android/`, `web/`) have not been generated yet on your machine:

```powershell
cd Source-Code
flutter create . --project-name neighbourhood_directory --org com.example --platforms=android,web
```

Then fetch packages, verify, and run:

```powershell
flutter pub get
flutter analyze
flutter test
flutter run -d chrome --web-port=8080
```
