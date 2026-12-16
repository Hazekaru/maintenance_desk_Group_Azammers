**Maintenance Desk (Topic 19\)**

Course: CSCI 4311 Mobile Application Development

App Summary: A Flutter mobile application for hostel residents and maintenance staff to report broken fans, leaking taps, dead lights, and other fixture issues, and track their repair status from Open to In progress to Done.

**Team Members and Work Distribution**

1. Ahmad Irfan Mustaqim bin Zakaria (2317785) Parts Owned: Data model, 5 sample records, shared\_preferences persistence (reports and theme), README.,E9 Dark mode toggle.  
2. Mohamad Sohail bin Mohd Shukry (2310779) Parts Owned: List screen (live search, status filter chips, live open-count chip), reusable StatusBadge widget, E2 Sort menu (Newest first / Name A-Z).  
3. Muhammad Hafiz Haikal bin Abd. Jalil (2316589) Parts Owned: Detail screen, Advance status workflow with confirm dialog, delete report with confirm dialog, app navigation. Deliverable: 2-minute demo recording and final screen integration.

4. Azam Muzaffar bin Aldzahir (2318593) Parts Owned: Add/Edit report form, form validation (non-empty item/room and yyyy-MM-dd date format), E10 About this app screen with app info and team names.

**Core Features**

1. **Four Connected Screens** Reports List Screen: Displays all maintenance reports with search, status filters, sorting, and an add button. Report Details Screen: Shows full report information, status progression, edit shortcut, and delete action. Add / Edit Report Screen: Form for filing new reports or updating existing ones. About This App Screen: Displays course/app info, Dark Mode toggle, team members table, version/storage info, and a status guide.

2. **Data Model and Sample Data** Single RepairReport model (id, item, room, reportedOn, status, contact) seeded with the 5 Topic 19 sample items on first launch.

3. **Full CRUD and Status Workflow** Create: File a new report via the Add form. Read: Browse reports on the List screen and inspect full details on the Detail screen. Update: Edit any field via the Edit form, or advance status (Open \-\> In progress \-\> Done) with a confirmation dialog. Delete: Permanently remove a report after confirming in a dialog.

4. **Local Persistence** Uses shared\_preferences to save the report list and the Dark Mode preference locally on the device so data survives a full restart.

5. **Live Search and Filtering** Filters reports as you type (by item or room), filters by status chips (All, Open, In progress, Done), and displays a live open count chip.

6. **Form Validation** Enforces non-empty Item, non-empty Room, and a 10-character yyyy-MM-dd valid calendar date check on Reported On.

7. **Reusable Custom Widget** StatusBadge (grey Open, amber In progress, green Done) is reused across the List screen tiles, Detail screen header, and About screen Status Guide.

**Extensions Implemented**

**E2 \- Sort Menu** PopupMenuButton in the Reports List AppBar allowing users to sort reports by Newest first or Name (A-Z).

**E9 \- Dark Mode Toggle** SwitchListTile on the About screen that toggles dark mode across all 4 screens and persists the selected theme via shared\_preferences.

**E10 \- About This App Screen** Dedicated About tab featuring app description, course info, version/storage details, a Team Members table, and a Status Guide.

**Project Structure**

lib/main.dart \- App entry, ThemeMode state, shared\_preferences, and BottomNavigationBar lib/models/repair\_report.dart \- RepairReport model, JSON serialization, and 5 initial sample records lib/widgets/status\_badge.dart \- Reusable custom status badge widget lib/screens/reports\_list\_screen.dart \- List view, live search, filter chips, open count, and sort menu lib/screens/report\_detail\_screen.dart \- Detail view, Advance status workflow, and delete confirmation lib/screens/add\_edit\_report\_screen.dart \- Add/Edit form with validation rules lib/screens/about\_screen.dart \- App info, Dark Mode toggle, team table, and status guide

**How to Run**

1. Verify that Flutter is installed by running flutter \--version in the terminal.  
2. Extract the project folder and open it in VS Code, or navigate into it via terminal (cd maintenance\_desk).  
3. Run flutter pub get to install the shared\_preferences package.  
4. Start an Android Emulator, connect a physical phone with USB debugging enabled, or use Google Chrome. Run flutter devices to confirm the target device is detected.  
5. Run flutter run in the terminal and select your device (or press F5 in VS Code). To launch directly on Chrome, run flutter run \-d chrome.  
6. Press R in the terminal for a hot restart, or q to stop the app.

**How to Verify Persistence**

1. Add a new report, advance an existing report's status, or toggle Dark Mode in the About tab.  
2. Fully close and reopen the app on Android (or run flutter run \-d web-server \--web-port=5000 and reopen [http\://localhost:5000](http://localhost:5000) in Chrome).  
3. Confirm that all report changes and the selected theme remain saved