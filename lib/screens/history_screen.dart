import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';
import '../models/session_entry.dart';
import '../services/csv_export_service.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  void _exportData(BuildContext context) async {
    final box = Hive.box<SessionEntry>('sessions');

    if (box.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('No data to export')));
      return;
    }

    try {
      // Show loading indicator
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(child: CircularProgressIndicator()),
      );

      final entries = box.values.toList();
      await CsvExportService.exportToCSV(entries);

      if (context.mounted) {
        Navigator.pop(context); // Close loading dialog
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Data exported successfully')),
        );
      }
    } catch (e) {
      if (context.mounted) {
        Navigator.pop(context); // Close loading dialog
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Export failed: $e')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Session History'),
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            tooltip: 'Export as CSV',
            onPressed: () => _exportData(context),
          ),
        ],
      ),
      body: ValueListenableBuilder(
        valueListenable: Hive.box<SessionEntry>('sessions').listenable(),
        builder: (context, Box<SessionEntry> box, _) {
          if (box.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.inbox, size: 64, color: Colors.grey),
                  SizedBox(height: 16),
                  Text(
                    'No entries yet',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                ],
              ),
            );
          }

          final entries = box.values.toList().reversed.toList();

          return ListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: entries.length,
            itemBuilder: (context, index) {
              final entry = entries[index];
              return Card(
                margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                child: ExpansionTile(
                  title: Text(
                    DateFormat('MMM dd, yyyy').format(entry.date),
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    '${entry.startTime} - ${entry.endTime} • ${entry.duration}',
                  ),
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildDetailRow(
                            'Soft Start Time',
                            entry.softStartTime,
                          ),
                          _buildDetailRow('Start Time', entry.startTime),
                          _buildDetailRow('Start Time', entry.endTime),
                          _buildDetailRow('Location', entry.location),
                          _buildDetailRow('Trigger', entry.triggerType),
                          _buildDetailRow('Mental State', entry.mentalState),
                          _buildDetailRow('Mood', entry.mood),
                          _buildDetailRow('Satisfaction', entry.satisfaction),
                          _buildDetailRow(
                            'Climaxed',
                            entry.climaxed ? 'Yes' : 'No',
                          ),
                          _buildDetailRow(
                            'Motivation After',
                            entry.motivationAfter,
                          ),
                          _buildDetailRow('Regret', entry.regret),
                          _buildDetailRow('Tools Used', entry.toolsUsed),
                          _buildDetailRow('Hydration', entry.hydrationLevel),
                          _buildDetailRow('Drugs', entry.drugs),
                          if (entry.ssri.isNotEmpty)
                            _buildDetailRow('SSRI', entry.ssri),
                          if (entry.notes.isNotEmpty)
                            Padding(
                              padding: const EdgeInsets.only(top: 8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Notes:',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(entry.notes),
                                ],
                              ),
                            ),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              TextButton.icon(
                                onPressed: () {
                                  _showDeleteDialog(context, entry);
                                },
                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.red,
                                ),
                                label: const Text(
                                  'Delete',
                                  style: TextStyle(color: Colors.red),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 140,
            child: Text(
              '$label:',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }

  void _showDeleteDialog(BuildContext context, SessionEntry entry) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Entry'),
        content: const Text('Are you sure you want to delete this entry?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              entry.delete();
              Navigator.pop(context);
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('Entry deleted')));
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
