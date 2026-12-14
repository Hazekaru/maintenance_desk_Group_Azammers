import 'package:flutter/material.dart';
import '../models/repair_report.dart';
import '../widgets/status_badge.dart';
import 'add_edit_report_screen.dart';

class ReportDetailScreen extends StatefulWidget {
  final RepairReport report;
  final ValueChanged<RepairReport> onUpdate;
  final ValueChanged<String> onDelete;

  const ReportDetailScreen({
    super.key,
    required this.report,
    required this.onUpdate,
    required this.onDelete,
  });

  @override
  State<ReportDetailScreen> createState() => _ReportDetailScreenState();
}

class _ReportDetailScreenState extends State<ReportDetailScreen> {
  late RepairReport _report;

  @override
  void initState() {
    super.initState();
    _report = widget.report;
  }

  Future<void> _openEditForm() async {
    final updated = await Navigator.push<RepairReport>(
      context,
      MaterialPageRoute(
        builder: (_) => AddEditReportScreen(existingReport: _report),
      ),
    );

    if (!mounted || updated == null) return;

    setState(() => _report = updated);
    widget.onUpdate(updated);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Report updated.')),
    );
  }

  Future<void> _confirmAdvanceStatus() async {
    if (!_report.canAdvance) return;
    final next = _report.nextStatus;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Advance Status'),
        content: Text(
          'Move "${_report.item}" from ${_report.status} to $next?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Confirm'),
          ),
        ],
      ),
    );

    if (!mounted || confirmed != true) return;

    final updated = _report.copyWith(status: next);
    setState(() => _report = updated);
    widget.onUpdate(updated);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Status updated to $next.')),
    );
  }

  Future<void> _confirmDelete() async {
    final colorScheme = Theme.of(context).colorScheme;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Report'),
        content: Text('Delete "${_report.item}" permanently?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: colorScheme.error,
              foregroundColor: colorScheme.onError,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (!mounted || confirmed != true) return;

    widget.onDelete(_report.id);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Deleted "${_report.item}".')),
    );
    Navigator.pop(context);
  }

  Widget _buildDetailRow(
    BuildContext context,
    String label,
    String value,
  ) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 15,
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(width: 16),
          Flexible(
            child: Text(
              value.isEmpty ? '—' : value,
              textAlign: TextAlign.right,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: colorScheme.onSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Report Details'),
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: 'Edit report',
            icon: const Icon(Icons.edit_outlined),
            onPressed: _openEditForm,
          ),
          IconButton(
            tooltip: 'Delete report',
            icon: const Icon(Icons.delete_outline),
            onPressed: _confirmDelete,
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      const SizedBox(height: 12),
                      Text(
                        _report.item,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      StatusBadge(status: _report.status, large: true),
                      const SizedBox(height: 28),

                      // Details Card
                      Container(
                        decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.surface,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
                        ),
                        child: Column(
                          children: [
                            _buildDetailRow(context, 'Room', _report.room),
                            const Divider(height: 1),
                            _buildDetailRow(
                              context,
                              'Reported On',
                              _report.reportedOn,
                            ),
                            const Divider(height: 1),
                            _buildDetailRow(
                              context,
                              'Contact',
                              _report.contact,
                            ),
                            const Divider(height: 1),
                            _buildDetailRow(context, 'Status', _report.status),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Advance Status Button
              SizedBox(
                width: double.infinity,
                height: 48,
                child: FilledButton(
                  onPressed: _report.canAdvance ? _confirmAdvanceStatus : null,
                  style: FilledButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    _report.canAdvance
                        ? 'Advance to ${_report.nextStatus}'
                        : 'Completed (Done)',
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // Delete Button
              SizedBox(
                width: double.infinity,
                height: 48,
                child: OutlinedButton(
                  onPressed: _confirmDelete,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Theme.of(context).colorScheme.onSurface,
                    side: BorderSide(color: colorScheme.error),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Delete report',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}