import 'package:flutter/material.dart';
import 'models/repair_report.dart';
import 'screens/about_screen.dart';
import 'screens/add_edit_report_screen.dart';
import 'screens/report_detail_screen.dart';
import 'screens/reports_list_screen.dart';

void main() {
  runApp(const MaintenanceDeskApp());
}

class MaintenanceDeskApp extends StatelessWidget {
  const MaintenanceDeskApp({super.key});

  @override
  Widget build(BuildContext context) {
    final lightScheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF22252A),
      brightness: Brightness.light,
    );
    final darkScheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF22252A),
      brightness: Brightness.dark,
    );

    return MaterialApp(
      title: 'Maintenance Desk',
      debugShowCheckedModeBanner: false,
      // Extension E9 (Dark Mode): swap themeMode with a state toggle
      themeMode: ThemeMode.light,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: lightScheme,
        scaffoldBackgroundColor: lightScheme.surface,
        appBarTheme: AppBarTheme(
          backgroundColor: lightScheme.surface,
          foregroundColor: lightScheme.onSurface,
          elevation: 0,
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: darkScheme,
        scaffoldBackgroundColor: darkScheme.surface,
        appBarTheme: AppBarTheme(
          backgroundColor: darkScheme.surface,
          foregroundColor: darkScheme.onSurface,
          elevation: 0,
        ),
      ),
      home: const MainShell(),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentTab = 0;

  // Milestone 1: in-memory dummy data.
  // Milestone 2 (Irfan): load/save this list using shared_preferences.
  final List<RepairReport> _reports = List.of(initialDummyReports);

  Future<void> _openAddReport() async {
    final created = await Navigator.push<RepairReport>(
      context,
      MaterialPageRoute(builder: (_) => const AddEditReportScreen()),
    );

    if (!mounted || created == null) return;

    setState(() => _reports.add(created));
    // Milestone 2: await _storage.save(_reports);
  }

  void _openReportDetail(RepairReport report) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ReportDetailScreen(
          report: report,
          onUpdate: _updateReport,
          onDelete: _deleteReport,
        ),
      ),
    );
  }

  void _updateReport(RepairReport updated) {
    setState(() {
      final index = _reports.indexWhere((r) => r.id == updated.id);
      if (index != -1) {
        _reports[index] = updated;
      }
    });
    // Milestone 2: _storage.save(_reports);
  }

  void _deleteReport(String id) {
    setState(() {
      _reports.removeWhere((r) => r.id == id);
    });
    // Milestone 2: _storage.save(_reports);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    final screens = [
      ReportsListScreen(
        reports: _reports,
        onTapReport: _openReportDetail,
        onAddTap: _openAddReport,
      ),
      const AboutScreen(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _currentTab,
        children: screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentTab,
        selectedItemColor: colorScheme.primary,
        unselectedItemColor: colorScheme.onSurfaceVariant,
        backgroundColor: colorScheme.surface,
        onTap: (index) => setState(() => _currentTab = index),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.assignment_outlined),
            activeIcon: Icon(Icons.assignment),
            label: 'Reports',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.info_outline),
            activeIcon: Icon(Icons.info),
            label: 'About',
          ),
        ],
      ),
    );
  }
}