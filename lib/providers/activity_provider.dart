import 'package:flutter/material.dart';

class ActivityProvider with ChangeNotifier {
  final List<Map<String, dynamic>> _activities = [];

  List<Map<String, dynamic>> get activities => _activities;

  // Get activities for the current week
  List<Map<String, dynamic>> get weeklyActivities {
    final now = DateTime.now();
    final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
    final endOfWeek = startOfWeek.add(const Duration(days: 6));

    return _activities.where((activity) {
      final activityDate = DateTime.parse(activity['completedAt']);
      return activityDate.isAfter(
            startOfWeek.subtract(const Duration(days: 1)),
          ) &&
          activityDate.isBefore(endOfWeek.add(const Duration(days: 1)));
    }).toList()..sort(
      (a, b) => DateTime.parse(
        b['completedAt'],
      ).compareTo(DateTime.parse(a['completedAt'])),
    );
  }

  void addActivity({
    required String taskName,
    required String description,
    required String type, // 'vaccination', 'feeding', 'cleaning', etc.
    String? batchId,
    String? batchName,
  }) {
    final activity = {
      'id': DateTime.now().millisecondsSinceEpoch.toString(),
      'taskName': taskName,
      'description': description,
      'type': type,
      'batchId': batchId,
      'batchName': batchName,
      'completedAt': DateTime.now().toIso8601String(),
    };

    _activities.add(activity);
    notifyListeners();
  }

  void removeActivity(String activityId) {
    _activities.removeWhere((activity) => activity['id'] == activityId);
    notifyListeners();
  }

  void clearOldActivities() {
    final thirtyDaysAgo = DateTime.now().subtract(const Duration(days: 30));
    _activities.removeWhere((activity) {
      final activityDate = DateTime.parse(activity['completedAt']);
      return activityDate.isBefore(thirtyDaysAgo);
    });
    notifyListeners();
  }

  // Get activity icon based on type
  IconData getActivityIcon(String type) {
    switch (type.toLowerCase()) {
      case 'vaccination':
        return Icons.medical_services_outlined;
      case 'feeding':
        return Icons.restaurant_outlined;
      case 'cleaning':
        return Icons.cleaning_services_outlined;
      case 'health_check':
        return Icons.health_and_safety_outlined;
      case 'medication':
        return Icons.medication_outlined;
      case 'breeding':
        return Icons.favorite_outlined;
      case 'harvesting':
        return Icons.agriculture_outlined;
      case 'planting':
        return Icons.eco_outlined;
      case 'watering':
        return Icons.water_drop_outlined;
      case 'maintenance':
        return Icons.build_outlined;
      default:
        return Icons.task_alt_outlined;
    }
  }

  // Get activity color based on type
  Color getActivityColor(String type) {
    switch (type.toLowerCase()) {
      case 'vaccination':
        return Colors.blue;
      case 'feeding':
        return Colors.orange;
      case 'cleaning':
        return Colors.purple;
      case 'health_check':
        return Colors.green;
      case 'medication':
        return Colors.red;
      case 'breeding':
        return Colors.pink;
      case 'harvesting':
        return Colors.amber;
      case 'planting':
        return Colors.lightGreen;
      case 'watering':
        return Colors.cyan;
      case 'maintenance':
        return Colors.grey;
      default:
        return Colors.indigo;
    }
  }
}
