import 'package:flutter/foundation.dart';

class ResourcesProvider with ChangeNotifier {
  // Store resource history with timestamps
  final List<Map<String, dynamic>> _resourceHistory = [];

  // Current resources
  List<Map<String, dynamic>> _resourceCategories = [];

  List<Map<String, dynamic>> get resourceCategories => _resourceCategories;
  List<Map<String, dynamic>> get resourceHistory => _resourceHistory;

  // Initialize with categories
  void initializeCategories(List<Map<String, dynamic>> categories) {
    _resourceCategories = categories;
    notifyListeners();
  }

  // Add or update resource category
  void updateCategory(Map<String, dynamic> category) {
    final index = _resourceCategories.indexWhere(
      (c) => c['id'] == category['id'],
    );
    if (index != -1) {
      _resourceCategories[index] = category;
    } else {
      _resourceCategories.add(category);
    }

    // Record history entry
    _recordHistory();
    notifyListeners();
  }

  // Add item to category
  void addItemToCategory(String categoryId, Map<String, dynamic> item) {
    final category = _resourceCategories.firstWhere(
      (c) => c['id'] == categoryId,
    );
    final items = category['items'] as List<Map<String, dynamic>>;
    items.add(item);

    _recordHistory();
    notifyListeners();
  }

  // Update item in category
  void updateItemInCategory(
    String categoryId,
    String itemId,
    Map<String, dynamic> updatedItem,
  ) {
    final category = _resourceCategories.firstWhere(
      (c) => c['id'] == categoryId,
    );
    final items = category['items'] as List<Map<String, dynamic>>;
    final index = items.indexWhere((i) => i['id'] == itemId);
    if (index != -1) {
      items[index] = updatedItem;
      _recordHistory();
      notifyListeners();
    }
  }

  // Delete item from category
  void deleteItemFromCategory(String categoryId, String itemId) {
    final category = _resourceCategories.firstWhere(
      (c) => c['id'] == categoryId,
    );
    final items = category['items'] as List<Map<String, dynamic>>;
    items.removeWhere((i) => i['id'] == itemId);

    _recordHistory();
    notifyListeners();
  }

  // Delete category
  void deleteCategory(String categoryId) {
    _resourceCategories.removeWhere((c) => c['id'] == categoryId);
    _recordHistory();
    notifyListeners();
  }

  // Record history snapshot
  void _recordHistory() {
    final snapshot = {
      'timestamp': DateTime.now(),
      'categories': _resourceCategories.map((category) {
        final items = category['items'] as List<Map<String, dynamic>>;
        return {
          'id': category['id'],
          'name': category['name'],
          'itemCount': items.length,
          'totalQuantity': _calculateTotalQuantity(items),
          'items': items
              .map(
                (item) => {
                  'id': item['id'],
                  'name': item['name'],
                  'quantity': item['quantity'],
                  'unit': item['unit'],
                },
              )
              .toList(),
        };
      }).toList(),
    };

    _resourceHistory.add(snapshot);

    // Keep only last 365 days of history
    final oneYearAgo = DateTime.now().subtract(const Duration(days: 365));
    _resourceHistory.removeWhere(
      (entry) => (entry['timestamp'] as DateTime).isBefore(oneYearAgo),
    );
  }

  // Calculate total quantity across all items
  double _calculateTotalQuantity(List<Map<String, dynamic>> items) {
    return items.fold(0.0, (sum, item) {
      try {
        return sum + double.parse(item['quantity'].toString());
      } catch (e) {
        return sum;
      }
    });
  }

  // Get growth data for a specific category
  Map<String, dynamic> getCategoryGrowth(String categoryName) {
    final monthlyData = <String, int>{};
    final yearlyData = <int, int>{};

    for (var entry in _resourceHistory) {
      final timestamp = entry['timestamp'] as DateTime;
      final categories = entry['categories'] as List;

      final category = categories.firstWhere(
        (c) => c['name'] == categoryName,
        orElse: () => {'itemCount': 0},
      );

      final itemCount = category['itemCount'] as int;

      // Monthly data
      final monthKey =
          '${timestamp.year}-${timestamp.month.toString().padLeft(2, '0')}';
      monthlyData[monthKey] = itemCount;

      // Yearly data
      yearlyData[timestamp.year] = itemCount;
    }

    return {'monthly': monthlyData, 'yearly': yearlyData};
  }

  // Get overall growth statistics
  Map<String, dynamic> getOverallGrowthStats() {
    if (_resourceHistory.isEmpty) {
      return {
        'totalCategories': _resourceCategories.length,
        'totalItems': _getTotalItems(),
        'growthRate': 0.0,
        'monthlyGrowth': {},
      };
    }

    final now = DateTime.now();
    final thirtyDaysAgo = now.subtract(const Duration(days: 30));

    // Get current total
    final currentTotal = _getTotalItems();

    // Get total from 30 days ago
    final oldEntry = _resourceHistory.lastWhere(
      (entry) => (entry['timestamp'] as DateTime).isBefore(thirtyDaysAgo),
      orElse: () => _resourceHistory.first,
    );

    final oldTotal = (oldEntry['categories'] as List).fold<int>(
      0,
      (sum, cat) => sum + (cat['itemCount'] as int),
    );

    // Calculate growth rate
    final growthRate = oldTotal > 0
        ? ((currentTotal - oldTotal) / oldTotal * 100)
        : 0.0;

    // Monthly growth data
    final monthlyGrowth = <String, int>{};
    for (var entry in _resourceHistory) {
      final timestamp = entry['timestamp'] as DateTime;
      final monthKey =
          '${timestamp.year}-${timestamp.month.toString().padLeft(2, '0')}';
      final total = (entry['categories'] as List).fold<int>(
        0,
        (sum, cat) => sum + (cat['itemCount'] as int),
      );
      monthlyGrowth[monthKey] = total;
    }

    return {
      'totalCategories': _resourceCategories.length,
      'totalItems': currentTotal,
      'growthRate': growthRate,
      'monthlyGrowth': monthlyGrowth,
      'previousTotal': oldTotal,
    };
  }

  // Get total items across all categories
  int _getTotalItems() {
    return _resourceCategories.fold<int>(
      0,
      (sum, category) => sum + (category['items'] as List).length,
    );
  }

  // Get category-wise breakdown
  List<Map<String, dynamic>> getCategoryBreakdown() {
    return _resourceCategories.map((category) {
      final items = category['items'] as List<Map<String, dynamic>>;
      return {
        'name': category['name'],
        'icon': category['icon'],
        'color': category['color'],
        'itemCount': items.length,
        'totalQuantity': _calculateTotalQuantity(items),
      };
    }).toList();
  }

  // Get year-over-year comparison
  Map<String, dynamic> getYearOverYearComparison() {
    final currentYear = DateTime.now().year;
    final lastYear = currentYear - 1;

    final currentYearData = _resourceHistory.where((entry) {
      final timestamp = entry['timestamp'] as DateTime;
      return timestamp.year == currentYear;
    }).toList();

    final lastYearData = _resourceHistory.where((entry) {
      final timestamp = entry['timestamp'] as DateTime;
      return timestamp.year == lastYear;
    }).toList();

    final currentYearTotal = currentYearData.isEmpty
        ? 0
        : (currentYearData.last['categories'] as List).fold<int>(
            0,
            (sum, cat) => sum + (cat['itemCount'] as int),
          );

    final lastYearTotal = lastYearData.isEmpty
        ? 0
        : (lastYearData.last['categories'] as List).fold<int>(
            0,
            (sum, cat) => sum + (cat['itemCount'] as int),
          );

    final percentageChange = lastYearTotal > 0
        ? ((currentYearTotal - lastYearTotal) / lastYearTotal * 100)
        : 0.0;

    return {
      'currentYear': currentYear,
      'currentYearTotal': currentYearTotal,
      'lastYear': lastYear,
      'lastYearTotal': lastYearTotal,
      'percentageChange': percentageChange,
    };
  }
}
