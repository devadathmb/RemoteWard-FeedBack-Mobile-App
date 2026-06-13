import 'dart:io';
import 'package:csv/csv.dart';
import 'package:path_provider/path_provider.dart';
import '../../data/models/database.dart';
import '../../di/locator.dart';

class ExportService {
  final AppDatabase _db = locator<AppDatabase>();

  /// Fetches data, converts to CSV, and saves to the Downloads folder.
  /// Returns the file path if successful, or null if it fails.
  Future<String?> exportFeedbackToCsv() async {
    try {
      // 1. Fetch all feedback entries from the Drift Database
      final entries = await _db.select(_db.feedbackEntries).get();

      // 2. Create the CSV Header Row (Matching assignment requirements exactly)
      List<List<dynamic>> csvData = [
        [
          'Device Owner',
          'User Details',
          'Bug/Issue',
          'User Device',
          'Description and Media Links',
        ],
      ];

      // 3. Loop through the database records and map to the 5 columns
      for (var entry in entries) {
        // Concatenate User Details
        final String userDetails =
            'Name: ${entry.submitterName}\n'
            'Email: ${entry.submitterEmail}\n'
            'Contact: ${entry.submitterContact}';

        // Concatenate Description and Media Links
        final String descriptionAndMedia =
            'Description: ${entry.bugDescription}\n\n'
            'Media Links: ${entry.mediaLinks ?? "No media attached"}';

        csvData.add([
          entry.deviceOwner,
          userDetails,
          'Bug Report', // Static assignment for the bug/issue column
          entry.userDevice,
          descriptionAndMedia,
        ]);
      }

      // 4. Convert the Dart Lists into a single comma-separated String
      // 4. Convert the Dart Lists into a single comma-separated String
      // The 'csv' object is now the main entry point in version 8.x
      String csvString = csv.encode(csvData);
      // 5. Locate the Scoped Storage "Downloads" Directory
      Directory? directory;
      if (Platform.isAndroid) {
        // Standard public Downloads folder for Android
        directory = Directory('/storage/emulated/0/Download');
      } else {
        // Fallback for iOS testing
        directory = await getApplicationDocumentsDirectory();
      }

      // 6. Create the file and write the data
      final fileName =
          'Feedback_Export_${DateTime.now().millisecondsSinceEpoch}.csv';
      final path = '${directory.path}/$fileName';
      final file = File(path);

      await file.writeAsString(csvString);

      return path; // Return the path so we can show it to the user
    } catch (e) {
      print('Error during CSV export: $e');
      return null;
    }
  }
}
