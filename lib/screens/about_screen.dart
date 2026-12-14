import 'package:flutter/material.dart';
import '../widgets/status_badge.dart';

class AboutScreen extends StatelessWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onToggleDarkMode;

  const AboutScreen({
    super.key,
    required this.isDarkMode,
    required this.onToggleDarkMode,
  });

  BoxDecoration _cardDecoration(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return BoxDecoration(
      color: colorScheme.surface,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: colorScheme.outlineVariant),
    );
  }

  Widget _buildStatusGuideRow(String status, String description) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          SizedBox(
            width: 96,
            child: Align(
              alignment: Alignment.centerLeft,
              child: StatusBadge(status: status),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              description,
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // App Title Card
          Container(
            padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
            decoration: _cardDecoration(context),
            child: const Column(
              children: [
                Icon(Icons.build_outlined, size: 48),
                SizedBox(height: 12),
                Text(
                  'Maintenance Desk',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                Text(
                  'CSCI 4311 Mobile\nApplication Development',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 15),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // E9: Dark Mode Toggle Card
          Container(
            decoration: _cardDecoration(context),
            child: SwitchListTile(
              secondary: Icon(
                isDarkMode ? Icons.dark_mode : Icons.light_mode_outlined,
              ),
              title: const Text('Dark Mode'),
              subtitle: Text(isDarkMode ? 'Dark theme enabled' : 'Light theme enabled'),
              value: isDarkMode,
              onChanged: onToggleDarkMode,
            ),
          ),
          const SizedBox(height: 14),

          // Description Card
          Container(
            padding: const EdgeInsets.all(18),
            decoration: _cardDecoration(context),
            child: const Text(
              'Report broken fans, leaking taps, and dead lights and track repair status.',
              style: TextStyle(fontSize: 15, height: 1.4),
            ),
          ),
          const SizedBox(height: 14),

          // Version & Storage Card
          Container(
            decoration: _cardDecoration(context),
            child: const Column(
              children: [
                ListTile(
                  title: Text('Version'),
                  trailing: Text(
                    '1.0',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                  ),
                ),
                Divider(height: 1),
                ListTile(
                  title: Text('Storage'),
                  trailing: Text(
                    'Local Device',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Repair Status Guide Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: _cardDecoration(context),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Status Guide',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                _buildStatusGuideRow('Open', 'Reported and waiting for action.'),
                _buildStatusGuideRow(
                    'In progress', 'Maintenance team is working on the fix.'),
                _buildStatusGuideRow('Done', 'Repair completed and closed.'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}