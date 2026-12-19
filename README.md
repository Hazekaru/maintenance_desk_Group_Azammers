# Maintenance Desk — CSCI 4311 Group Project

Section 2 · Group <number> (Azammers) · Topic 19 — Maintenance Desk

## Members

1. Ahmad Irfan Mustaqim bin Zakaria (2317785) — built: RepairReport data model, sample data, shared_preferences persistence, E9 Dark Mode toggle, README.md
2. Mohamad Sohail bin Mohd Shukry (2310779) — built: Reports List screen (live search, status filter chips, live open-count chip), StatusBadge widget, E2 Sort menu
3. Muhammad Hafiz Haikal bin Abd. Jalil (2316589) — built: App navigation (bottom tabs & routing), Report Details screen, Advance status workflow + confirm dialog, Delete report + confirm dialog
4. Azam Muzaffar bin Aldzahir (2318593) — built: Add/Edit Report form, form validation, E10 About This App screen (app info & team names)

## How to run it

flutter pub get
flutter run

## Demo videos (unlisted — total ~15 min)

| Member | Demonstrates | Link |
|---|---|---|
| Muhammad Hafiz Haikal bin Abd. Jalil | Bottom-nav tabs (Reports / About), Report Details (reused StatusBadge), Advance status (Open -> In progress -> Done with confirm dialog), Delete report (Cancel first, then confirm), and brief code walkthrough | <https://youtu.be/XgxrJt5D1bM> |
| Azam Muzaffar bin Aldzahir | Add Report form validation (empty item, empty room, invalid date format), saving a new report, editing an existing report, and E10 About This App screen (app info & team names) | <https://youtu.be/XgxrJt5D1bM> |
| Mohamad Sohail bin Mohd Shukry | Reports List screen (live search by item & room, status filter chips, live open-count chip), reusable StatusBadge, and E2 Sort menu (Newest first vs Name A–Z) | <https://youtu.be/XgxrJt5D1bM> |
| Ahmad Irfan Mustaqim bin Zakaria | E9 Dark Mode toggle across all screens, RepairReport model/JSON storage walkthrough, and shared_preferences full-restart persistence test | <https://youtu.be/XgxrJt5D1bM> |

## Features checklist

Core spec:
- [/] 1. Four screens — list, detail, add/edit form, About
- [/] 2. One model class with 5+ fields (RepairReport: id, item, room, reportedOn, status, contact)
- [/] 3. Full CRUD — add, read, edit, delete with confirm dialog
- [/] 4. Data survives a restart (shared_preferences)
- [/] 5. Search / filter on the list
- [/] 6. Form validation — at least 2 rules (non-empty item, non-empty room, yyyy-MM-dd date check)
- [/] 7. One custom widget reused in 2 places (StatusBadge used on list cards, detail screen, and About status guide)

Extensions (required: members - 1 = 3):
- [/] E2 Sort menu (PopupMenuButton to sort by newest first or name A–Z)
- [/] E9 Dark mode toggle (ThemeMode persisted with shared_preferences)
- [/] E10 About this app screen (app info, status guide, and team names)

## Contribution table

| Member | Built ||---|---|
| Ahmad Irfan Mustaqim bin Zakaria | lib/models/repair_report.dart, lib/main.dart (shared_preferences load/save & E9 Dark Mode), README.md |
| Mohamad Sohail bin Mohd Shukry | lib/screens/reports_list_screen.dart (live search, filter chips, open-count chip, E2 sort menu), lib/widgets/status_badge.dart |
| Muhammad Hafiz Haikal bin Abd. Jalil | lib/main.dart (BottomNavigationBar & routing), lib/screens/report_detail_screen.dart (detail view, advance status & delete confirm dialogs) |
| Azam Muzaffar bin Aldzahir | lib/screens/add_edit_report_screen.dart (Add/Edit report form & validation rules), lib/screens/about_screen.dart (E10 About This App screen & team table) |