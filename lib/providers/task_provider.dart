import 'package:flutter/material.dart';

class TaskProvider with ChangeNotifier {
  final List<Map<String, dynamic>> _tasks = [];

  List<Map<String, dynamic>> get tasks => _tasks;

  // Get tasks for the current week
  List<Map<String, dynamic>> get weeklyTasks {
    final now = DateTime.now();
    final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
    final endOfWeek = startOfWeek.add(const Duration(days: 6));

    return _tasks.where((task) {
      final taskDate = DateTime.parse(task['date']);
      return taskDate.isAfter(startOfWeek.subtract(const Duration(days: 1))) &&
          taskDate.isBefore(endOfWeek.add(const Duration(days: 1)));
    }).toList()..sort(
      (a, b) => DateTime.parse(a['date']).compareTo(DateTime.parse(b['date'])),
    );
  }

  // Get tasks for a specific day
  List<Map<String, dynamic>> getTasksForDay(DateTime day) {
    return _tasks.where((task) {
      final taskDate = DateTime.parse(task['date']);
      return taskDate.year == day.year &&
          taskDate.month == day.month &&
          taskDate.day == day.day;
    }).toList();
  }

  // Get upcoming tasks
  List<Map<String, dynamic>> get upcomingTasks {
    final now = DateTime.now();
    return _tasks.where((task) {
      final taskDate = DateTime.parse(task['date']);
      return taskDate.isAfter(now) || _isSameDay(taskDate, now);
    }).toList()..sort(
      (a, b) => DateTime.parse(a['date']).compareTo(DateTime.parse(b['date'])),
    );
  }

  bool _isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }

  void addTask(Map<String, dynamic> task) {
    task['id'] = DateTime.now().millisecondsSinceEpoch.toString();
    task['createdAt'] = DateTime.now().toIso8601String();
    _tasks.add(task);
    notifyListeners();
  }

  void updateTask(String taskId, Map<String, dynamic> updatedData) {
    final index = _tasks.indexWhere((task) => task['id'] == taskId);
    if (index != -1) {
      _tasks[index] = {..._tasks[index], ...updatedData};
      notifyListeners();
    }
  }

  void deleteTask(String taskId) {
    _tasks.removeWhere((task) => task['id'] == taskId);
    notifyListeners();
  }

  void toggleTaskCompletion(String taskId) {
    final index = _tasks.indexWhere((task) => task['id'] == taskId);
    if (index != -1) {
      _tasks[index]['completed'] = !(_tasks[index]['completed'] ?? false);
      notifyListeners();
    }
  }

  Map<String, dynamic>? getTaskById(String taskId) {
    try {
      return _tasks.firstWhere((task) => task['id'] == taskId);
    } catch (e) {
      return null;
    }
  }

  // Get task icon based on name/type
  IconData getTaskIcon(String taskName) {
    final name = taskName.toLowerCase();

    if (name.contains('vaccin') || name.contains('inject')) {
      return Icons.medical_services_outlined;
    } else if (name.contains('feed') || name.contains('food')) {
      return Icons.restaurant_outlined;
    } else if (name.contains('clean') || name.contains('wash')) {
      return Icons.cleaning_services_outlined;
    } else if (name.contains('health') || name.contains('check')) {
      return Icons.health_and_safety_outlined;
    } else if (name.contains('medic') || name.contains('treat')) {
      return Icons.medication_outlined;
    } else if (name.contains('breed') || name.contains('mate')) {
      return Icons.favorite_outlined;
    } else if (name.contains('harvest') || name.contains('collect')) {
      return Icons.agriculture_outlined;
    } else if (name.contains('plant') || name.contains('seed')) {
      return Icons.eco_outlined;
    } else if (name.contains('water') || name.contains('irrigat')) {
      return Icons.water_drop_outlined;
    } else if (name.contains('repair') ||
        name.contains('fix') ||
        name.contains('maintain')) {
      return Icons.build_outlined;
    } else {
      return Icons.task_alt_outlined;
    }
  }

  // Get task color based on priority
  Color getTaskColor(String priority) {
    switch (priority.toLowerCase()) {
      case 'high':
        return Colors.red;
      case 'medium':
        return Colors.orange;
      case 'low':
        return Colors.green;
      default:
        return Colors.blue;
    }
  }

  // Get task type for activity tracking
  String getTaskType(String taskName) {
    final name = taskName.toLowerCase();

    if (name.contains('vaccin') || name.contains('inject')) {
      return 'vaccination';
    } else if (name.contains('feed') || name.contains('food')) {
      return 'feeding';
    } else if (name.contains('clean') || name.contains('wash')) {
      return 'cleaning';
    } else if (name.contains('health') || name.contains('check')) {
      return 'health_check';
    } else if (name.contains('medic') || name.contains('treat')) {
      return 'medication';
    } else if (name.contains('breed') || name.contains('mate')) {
      return 'breeding';
    } else if (name.contains('harvest') || name.contains('collect')) {
      return 'harvesting';
    } else if (name.contains('plant') || name.contains('seed')) {
      return 'planting';
    } else if (name.contains('water') || name.contains('irrigat')) {
      return 'watering';
    } else if (name.contains('repair') ||
        name.contains('fix') ||
        name.contains('maintain')) {
      return 'maintenance';
    } else {
      return 'general';
    }
  }
}
