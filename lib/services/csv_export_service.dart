import 'dart:io';
import 'package:csv/csv.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import '../models/session_entry.dart';

class CsvExportService {
  static Future<void> exportToCSV(List<SessionEntry> entries) async {
    if (entries.isEmpty) {
      throw Exception('No entries to export');
    }

    // Create CSV data
    List<List<dynamic>> rows = [];

    // Add headers
    rows.add([
      'Date',
      'Start Time',
      'End Time',
      'Trigger Type',
      'Mental State',
      'Mood',
      'Duration',
      'Satisfaction',
      'Climaxed',
      'Motivation After',
      'Regret',
      'Tools Used',
      'Location',
      'Hydration Level',
      'Drugs',
      'SSRI Usage (mg)',
      'Notes',
    ]);

    // Add data rows
    for (var entry in entries) {
      rows.add([
        DateFormat('yyyy-MM-dd').format(entry.date),
        entry.startTime,
        entry.endTime,
        entry.triggerType,
        entry.mentalState,
        entry.mood,
        entry.duration,
        entry.satisfaction,
        entry.climaxed ? 'Yes' : 'No',
        entry.motivationAfter,
        entry.regret,
        entry.toolsUsed,
        entry.location,
        entry.hydrationLevel,
        entry.drugs,
        entry.ssriUsage,
        entry.notes,
      ]);
    }

    // Convert to CSV string
    String csv = const ListToCsvConverter().convert(rows);

    // Get temporary directory
    final directory = await getTemporaryDirectory();
    final timestamp = DateFormat('yyyyMMdd_HHmmss').format(DateTime.now());
    final path = '${directory.path}/session_tracker_export_$timestamp.csv';

    // Write to file
    final file = File(path);
    await file.writeAsString(csv);

    // Share the file
    await Share.shareXFiles(
      [XFile(path)],
      subject: 'Session Tracker Data Export',
      text:
          'Session tracking data exported on ${DateFormat('MMM dd, yyyy').format(DateTime.now())}',
    );
  }
}
