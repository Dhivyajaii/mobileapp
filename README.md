# Workvia

A neighbourhood workshop organizer directory built with **Flutter** and **Material 3**.

## Description

Residents may struggle to coordinate or find reliable information about workshop organizers in their neighbourhood. **Workvia** provides a shared place to record details, connect people, and follow up on community needs.

## Outcome

Users can maintain organized workshop organizer records, update entries over time, and retrieve a clear summary of current status.

---

## Current Features (`Source-Code/`)

- **Directory View** — Browse local listings (Workshop Organizers, Local Services, Community Groups, Local Businesses) with live search and category filter chips.
- **Workshops Tab** — Focused view for workshop organizers searchable by name, category, contact details, schedule, location, and neighbourhood.
- **Add Workshop Organizer Form** — Structured into **Organizer Details**, **Neighbourhood & Schedule**, and **Contact Details** with validation for name, description, neighbourhood, location, schedule, phone, and email.
- **Listing Details Screen** — Full organizer profile with one-tap copy for phone/email, bookmarking, and removal for user-added entries.
- **Saved Tab** — Quick access to bookmarked listings.
- **Material 3 Theme** — Clean light and dark theme following system preference.

## Planned Capabilities (Roadmap)

- Edit/update existing workshop organizer records and status (Active, Upcoming, Needs Follow-Up, Paused, Completed).
- Follow-up notes and community need requests linked to each organizer.
- Status summary dashboard (total organizers, breakdown by neighbourhood/category, upcoming sessions, pending follow-ups).
- Local offline persistence (`shared_preferences` or SQLite/Hive) so changes survive app restarts.
- Export/share a clean neighbourhood summary report.

---

## Core Organizer Record Fields

| Field | Description |
| --- | --- |
| `name` | Organizer or studio name |
| `category` | Entry type (`workshopOrganizer`, `service`, `communityGroup`, `localBusiness`) |
| `workshopCategory` | Topic area (e.g., Pottery & Ceramics, Coding & Tech, Arts & Crafts) |
| `description` | Summary of workshops, skill level, and materials |
| `neighbourhood` | Neighbourhood area (e.g., Maple Heights, Oakwood, Cedar Park) |
| `location` | Specific venue or room |
| `schedule` | Recurring days and times |
| `contactPhone` | Phone number for quick coordination |
| `contactEmail` | Email address for inquiries |
| `isSaved` | Bookmark flag for quick access |
| `isUserAdded` | Tracks entries created by the user |

---

## Project Structure

```text
Common-Template/
├── Source-Code/                # Flutter application (run flutter commands here)
│   ├── lib/
│   │   ├── main.dart
│   │   ├── data/seed_data.dart
│   │   ├── models/directory_entry.dart
│   │   ├── screens/
│   │   │   ├── add_organizer_screen.dart
│   │   │   ├── directory_screen.dart
│   │   │   ├── entry_detail_screen.dart
│   │   │   ├── home_shell.dart
│   │   │   └── saved_screen.dart
│   │   ├── state/directory_controller.dart
│   │   ├── theme/app_theme.dart
│   │   └── widgets/entry_card.dart
│   ├── test/
│   │   └── directory_controller_test.dart
│   ├── analysis_options.yaml
│   ├── pubspec.yaml
│   └── README.md
├── assets/screenshots/         # Development screenshots
├── apk/                        # Release .apk / .aab output folder
├── setup/                      # Commit workflow skill, AGENTS.md, keylogger scripts
├── CHANGELOG.md                # Commit-by-commit progression log
└── README.md                   # This file
```

---

## Getting Started

1. Open a terminal in `Source-Code/`:

   ```powershell
   cd Source-Code
   ```

2. If platform runner folders (`android/`, `web/`) have not been generated yet:

   ```powershell
   flutter create . --project-name neighbourhood_directory --org com.example --platforms=android,web
   ```

3. Install dependencies, verify, and run:

   ```powershell
   flutter pub get
   flutter analyze
   flutter test
   flutter run -d chrome --web-port=8080
   ```

4. Build Android release artifacts (optional):

   ```powershell
   flutter build apk --release
   flutter build appbundle --release
   ```

---

## Verification & Workflow Notes

- **Unit tests**: `Source-Code/test/directory_controller_test.dart` covers adding workshop organizers, recording neighbourhood and contact details, filtering, searching, bookmarking, and removing entries.
- **Git & Changelog**: Every milestone follows the repository's two-commit progression workflow documented in [setup/AGENTS.md](setup/AGENTS.md) and logged in [CHANGELOG.md](CHANGELOG.md).
- **Repository**: [https://github.com/Dhivyajaii/mobileapp](https://github.com/Dhivyajaii/mobileapp)
