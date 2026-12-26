# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [2505025] - 2026-12-26 15:19:49 IST

- **Progression**: `671f4b4` --> `95a8dc2` --> `2505025`
- **Old Commit Hash**: `671f4b4` (changelog commit: `95a8dc2`)
- **New Commit Hash**: `2505025`
- **Timestamp (IST)**: `2026-12-26 15:19:49 IST`
- **Commit Message**: `docs(readme): document Workvia app overview, roadmap, and setup`

### Progression Summary
Rewrote the root `README.md` for **Workvia** with its problem statement, expected outcome, and repository overview.
Documented current features implemented in `Source-Code/`, planned roadmap capabilities, and core `DirectoryEntry` fields.
Added the project folder layout, Flutter setup/build commands, and references to unit tests, `setup/AGENTS.md`, and `CHANGELOG.md`.

### Keylogger Report
Local session logs in `setup/keylogger/Windows/logs/`: `2026-12-26__14-56-08.log` (624 B) and `2026-12-26__15-00-42.log` (440 B, updated during this session).
`setup/keylogger/Windows/klog_main.exe` and both `.log` files remain untracked and excluded from git commits.
Raw keystroke contents were not copied into `CHANGELOG.md`; no fabricated keylog summary or screenshot was added.

---

## [671f4b4] - 2026-12-26 15:14:34 IST

- **Progression**: `88e3b9d` --> `e404d82` --> `671f4b4`
- **Old Commit Hash**: `88e3b9d` (changelog commit: `e404d82`)
- **New Commit Hash**: `671f4b4`
- **Timestamp (IST)**: `2026-12-26 15:14:34 IST`
- **Commit Message**: `feat(directory): record organizer name, contact details, and neighbourhood`

### Progression Summary
Added a dedicated required `neighbourhood` field across `DirectoryEntry`, seed data, `DirectoryController` (including a `neighbourhoods` getter and search across neighbourhood, phone, and email), and unit tests.
Reorganized `AddOrganizerScreen` into clear **Organizer Details**, **Neighbourhood & Schedule**, and **Contact Details** sections with validation for name, neighbourhood, phone, and email.
Updated `EntryCard`, `EntryDetailScreen`, and `DirectoryScreen` search hints to surface organizer name, contact details, and neighbourhood clearly.
Verified balanced delimiters and import resolution across all 12 Dart files; Flutter SDK is not installed locally so `flutter analyze` and `flutter test` were not run.

### Keylogger Report
Local session logs in `setup/keylogger/Windows/logs/`: `2026-12-26__14-56-08.log` (624 B) and `2026-12-26__15-00-42.log` (201 B, updated during this session).
`setup/keylogger/Windows/klog_main.exe` and both `.log` files remain untracked and excluded from git commits.
Raw keystroke contents were not copied into `CHANGELOG.md`; no fabricated keylog summary or screenshot was added.

---

## [88e3b9d] - 2026-12-26 15:06:25 IST

- **Progression**: `8c065aa` --> `88e3b9d`
- **Old Commit Hash**: `8c065aa`
- **New Commit Hash**: `88e3b9d`
- **Timestamp (IST)**: `2026-12-26 15:06:25 IST`
- **Commit Message**: `feat(directory): add neighbourhood directory app and workshop organizer flow`

### Progression Summary
Merged unrelated `origin/main` history into `main` (`8c065aa`) and combined `README.md`.
Built a Material 3 Flutter Neighbourhood Directory app in `Source-Code/` with Directory, Workshops, and Saved tabs plus an Entry Detail screen.
Added the validated Add Workshop Organizer form (name, workshop category, description, schedule, location, phone, email) and unit tests in `test/directory_controller_test.dart`.
Verified balanced delimiters and import resolution across all 12 Dart files; Flutter SDK is not installed on this machine, so `flutter analyze`, `flutter test`, and Chrome screenshot capture were not run.

### Keylogger Report
Local session logs exist in `setup/keylogger/Windows/logs/`: `2026-12-26__14-56-08.log` (624 B) and `2026-12-26__15-00-42.log` (101 B).
`setup/keylogger/Windows/klog_main.exe` and both `.log` files remain untracked and were intentionally excluded from git commits.
Raw keystroke contents were not copied into `CHANGELOG.md`; no fabricated keylog summary or screenshot was added.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
