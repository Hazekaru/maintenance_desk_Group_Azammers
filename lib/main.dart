import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'models/repair_report.dart';
import 'screens/about_screen.dart';
import 'screens/add_edit_report_screen.dart';
import 'screens/report_detail_screen.dart';
import 'screens/reports_list_screen.dart';

void main() {
  runApp(const MaintenanceDeskApp());
}

class MaintenanceDeskApp extends StatefulWidget {
  const MaintenanceDeskApp({super.key});

  @override
  State<MaintenanceDeskApp> createState() => _MaintenanceDeskAppState();
}

class _MaintenanceDeskAppState extends State<MaintenanceDeskApp> {
  static const String _darkModeKey = 'is_dark_mode';

  // E9: Dark mode state held at the root so all 4 screens update together
  bool _isDarkMode = false;

  @override
  void initState() {
    super.initState();
    _loadThemePreference();
  }

  Future<void> _loadThemePreference() async {
    final prefs = await SharedPreferences.getInstance();
    final savedDarkMode = prefs.getBool(_darkModeKey) ?? false;
    if (!mounted) return;
    setState(() => _isDarkMode = savedDarkMode);
  }

  Future<void> _toggleDarkMode(bool value) async {
    setState(() => _isDarkMode = value);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_darkModeKey, value);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Maintenance Desk',
      debugShowCheckedModeBanner: false,
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFFAFAFA),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF22252A),
          brightness: Brightness.light,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black87,
          elevation: 0,
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF90CAF9),
          brightness: Brightness.dark,
        ),
      ),
      home: MainShell(
        isDarkMode: _isDarkMode,
        onToggleDarkMode: _toggleDarkMode,
      ),
    );
  }
}

class MainShell extends StatefulWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onToggleDarkMode;

  const MainShell({
    super.key,
    required this.isDarkMode,
    required this.onToggleDarkMode,
  });

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  static const String _reportsKey = 'maintenance_reports_v1';

  int _currentTab = 0;
  List<RepairReport> _reports = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadReports();
  }

  Future<void> _loadReports() async {
    final prefs = await SharedPreferences.getInstance();
    final rawJson = prefs.getString(_reportsKey);

    List<RepairReport> loadedReports;
    if (rawJson == null) {
      // First launch: seed with the 5 Milestone 1 sample items and save
      loadedReports = List.of(initialDummyReports);
      await _writeReports(prefs, loadedReports);
    } else {
      try {
        final decoded = jsonDecode(rawJson) as List<dynamic>;
        loadedReports = decoded
            .map((item) => RepairReport.fromJson(item as Map<String, dynamic>))
            .toList();
      } catch (_) {
        // Fallback if stored JSON is corrupted
        loadedReports = List.of(initialDummyReports);
        await _writeReports(prefs, loadedReports);
      }
    }

    if (!mounted) return;
    setState(() {
      _reports = loadedReports;
      _isLoading = false;
    });
  }

  Future<void> _writeReports(
    SharedPreferences prefs,
    List<RepairReport> reports,
  ) async {
    final encoded = jsonEncode(reports.map((r) => r.toJson()).toList());
    await prefs.setString(_reportsKey, encoded);
  }

  Future<void> _saveReports() async {
    final prefs = await SharedPreferences.getInstance();
    await _writeReports(prefs, _reports);
  }

  Future<void> _openAddReport() async {
    final created = await Navigator.push<RepairReport>(
      context,
      MaterialPageRoute(builder: (_) => const AddEditReportScreen()),
    );

    if (!mounted || created == null) return;

    setState(() => _reports.add(created));
    await _saveReports();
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
    _saveReports();
  }

  void _deleteReport(String id) {
    setState(() {
      _reports.removeWhere((r) => r.id == id);
    });
    _saveReports();
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final screens = [
      ReportsListScreen(
        reports: _reports,
        onTapReport: _openReportDetail,
        onAddTap: _openAddReport,
      ),
      AboutScreen(
        isDarkMode: widget.isDarkMode,
        onToggleDarkMode: widget.onToggleDarkMode,
      ),
    ];

    return Scaffold(
      body: screens[_currentTab],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentTab,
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