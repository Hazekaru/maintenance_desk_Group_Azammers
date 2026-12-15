import 'package:flutter/material.dart';
import '../models/repair_report.dart';
import '../widgets/status_badge.dart';

enum _SortOption { newest, name }

class ReportsListScreen extends StatefulWidget {
  final List<RepairReport> reports;
  final ValueChanged<RepairReport> onTapReport;
  final VoidCallback onAddTap;

  const ReportsListScreen({
    super.key,
    required this.reports,
    required this.onTapReport,
    required this.onAddTap,
  });

  @override
  State<ReportsListScreen> createState() => _ReportsListScreenState();
}

class _ReportsListScreenState extends State<ReportsListScreen> {
  String _searchQuery = '';
  String _selectedFilter = 'All';
  _SortOption _sortOption = _SortOption.newest;

  static const List<String> _filters = ['All', 'Open', 'In progress', 'Done'];

  String get _sortLabel =>
      _sortOption == _SortOption.newest ? 'Newest' : 'Name';

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    // Live open count computed directly inside build()
    final int openCount =
        widget.reports.where((r) => r.status == 'Open').length;

    // Filter by status chip + live search
    final List<RepairReport> filtered = widget.reports.where((report) {
      final matchesStatus =
          _selectedFilter == 'All' || report.status == _selectedFilter;
      final q = _searchQuery.trim().toLowerCase();
      final matchesSearch = q.isEmpty ||
          report.item.toLowerCase().contains(q) ||
          report.room.toLowerCase().contains(q);
      return matchesStatus && matchesSearch;
    }).toList();

    // Sort filtered list by selected option (newest date or item name A–Z)
    filtered.sort((a, b) {
      if (_sortOption == _SortOption.name) {
        final byName = a.item.toLowerCase().compareTo(b.item.toLowerCase());
        return byName != 0 ? byName : b.reportedOn.compareTo(a.reportedOn);
      }
      final byDate = b.reportedOn.compareTo(a.reportedOn);
      return byDate != 0
          ? byDate
          : a.item.toLowerCase().compareTo(b.item.toLowerCase());
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Maintenance Desk',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        surfaceTintColor: Colors.transparent,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: PopupMenuButton<_SortOption>(
              tooltip: 'Sort reports',
              initialValue: _sortOption,
              onSelected: (option) {
                setState(() => _sortOption = option);
              },
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: _SortOption.newest,
                  child: Row(
                    children: [
                      Icon(
                        Icons.check,
                        size: 18,
                        color: _sortOption == _SortOption.newest
                            ? colorScheme.primary
                            : Colors.transparent,
                      ),
                      const SizedBox(width: 8),
                      const Text('Newest first'),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: _SortOption.name,
                  child: Row(
                    children: [
                      Icon(
                        Icons.check,
                        size: 18,
                        color: _sortOption == _SortOption.name
                            ? colorScheme.primary
                            : Colors.transparent,
                      ),
                      const SizedBox(width: 8),
                      const Text('Name (A–Z)'),
                    ],
                  ),
                ),
              ],
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.sort, size: 18),
                    const SizedBox(width: 4),
                    Text(
                      _sortLabel,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Icon(Icons.arrow_drop_down, size: 18),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
            child: TextField(
              onChanged: (value) => setState(() => _searchQuery = value),
              decoration: InputDecoration(
                hintText: 'Search item or room',
                prefixIcon: const Icon(Icons.search, size: 20),
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(vertical: 10),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: const BorderSide(color: Color(0xFFCCCCCC)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: const BorderSide(color: Color(0xFFCCCCCC)),
                ),
              ),
            ),
          ),

          // Status Filter Chips + Live Open Count Chip
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                ..._filters.map((filter) {
                  final bool isSelected = _selectedFilter == filter;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(filter),
                      selected: isSelected,
                      showCheckmark: false,
                      selectedColor: colorScheme.primary,
                      backgroundColor: colorScheme.surface,
                      labelStyle: TextStyle(
                        color: isSelected
                            ? colorScheme.onPrimary
                            : colorScheme.onSurface,
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                        side: BorderSide(
                          color: isSelected
                              ? const Color(0xFF22252A)
                              : const Color(0xFFCCCCCC),
                        ),
                      ),
                      onSelected: (_) =>
                          setState(() => _selectedFilter = filter),
                    ),
                  );
                }),
                // Live "X still open" chip
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFBE9D7),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: const Color(0xFFE7B874)),
                  ),
                  child: Text(
                    '$openCount still open',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF6B4200),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // Report Cards List
          Expanded(
            child: filtered.isEmpty
                ? const Center(
                    child: Text(
                      'No matching reports found.',
                      style: TextStyle(color: Colors.grey),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 88),
                    itemCount: filtered.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final report = filtered[index];
                      return InkWell(
                        borderRadius: BorderRadius.circular(12),
                        onTap: () => widget.onTapReport(report),
                        child: Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: colorScheme.surface,
                            borderRadius: BorderRadius.circular(12),
                            border:
                                Border.all(color: colorScheme.outlineVariant),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          child: Text(
                                            report.item,
                                            style: const TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        StatusBadge(status: report.status),
                                      ],
                                    ),
                                    const SizedBox(height: 6),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              report.room,
                                              style: TextStyle(
                                                fontSize: 14,
                                                color: Colors.grey.shade700,
                                              ),
                                            ),
                                            const SizedBox(height: 2),
                                            Text(
                                              report.reportedOn,
                                              style: TextStyle(
                                                fontSize: 13,
                                                color: Colors.grey.shade600,
                                              ),
                                            ),
                                          ],
                                        ),
                                        Icon(
                                          Icons.chevron_right,
                                          color: colorScheme.onSurfaceVariant,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: widget.onAddTap,
        backgroundColor: const Color(0xFF22252A),
        foregroundColor: Colors.white,
        shape: const CircleBorder(),
        child: const Icon(Icons.add),
      ),
    );
  }
}