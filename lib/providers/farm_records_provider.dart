import 'package:flutter/foundation.dart';

class FarmRecordsProvider extends ChangeNotifier {
  // Store records by category ID
  final Map<String, List<Map<String, dynamic>>> _recordsByCategory = {};

  // Get records for a specific category
  List<Map<String, dynamic>> getRecords(String categoryId) {
    return _recordsByCategory[categoryId] ?? [];
  }

  // Get count for a specific category
  int getCategoryCount(String categoryId) {
    return _recordsByCategory[categoryId]?.length ?? 0;
  }

  // Get total count across all categories
  int getTotalCount() {
    return _recordsByCategory.values.fold(
      0,
      (sum, records) => sum + records.length,
    );
  }

  // Add a record to a category
  void addRecord(String categoryId, Map<String, dynamic> record) {
    if (!_recordsByCategory.containsKey(categoryId)) {
      _recordsByCategory[categoryId] = [];
    }
    _recordsByCategory[categoryId]!.add(record);
    notifyListeners();
  }

  // Update a record in a category
  void updateRecord(String categoryId, int index, Map<String, dynamic> record) {
    if (_recordsByCategory.containsKey(categoryId) &&
        index < _recordsByCategory[categoryId]!.length) {
      _recordsByCategory[categoryId]![index] = record;
      notifyListeners();
    }
  }

  // Delete a record from a category
  void deleteRecord(String categoryId, int index) {
    if (_recordsByCategory.containsKey(categoryId) &&
        index < _recordsByCategory[categoryId]!.length) {
      _recordsByCategory[categoryId]!.removeAt(index);
      notifyListeners();
    }
  }

  // Get all categories with their counts
  Map<String, int> getAllCategoryCounts() {
    final counts = <String, int>{};
    _recordsByCategory.forEach((categoryId, records) {
      counts[categoryId] = records.length;
    });
    return counts;
  }
}
