import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/auth_provider.dart';
import '../../providers/finances_provider.dart';
import '../../providers/task_provider.dart';
import '../../widgets/educational_content_widget.dart';
import '../../widgets/weather_widget.dart';
import '../resources/enhanced_resources_screen.dart';
import '../records/farm_records_screen.dart';
import '../farm/farm_details_screen.dart';
import '../tasks/farm_tasks_screen.dart';
import '../profile/user_profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String userName = 'Wangila';
  List<Map<String, dynamic>> userCards = []; // Store user-created cards
  late DateTime currentTime;

  @override
  void initState() {
    super.initState();
    currentTime = DateTime.now();
    _loadUserName();

    // Update time every second
    Stream.periodic(const Duration(seconds: 1), (i) => DateTime.now()).listen((
      time,
    ) {
      if (mounted) {
        setState(() {
          currentTime = time;
        });
      }
    });
  }

  void _loadUserName() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      try {
        final authProvider = Provider.of<AuthProvider>(context, listen: false);
        final user = authProvider.currentUser;
        if (user != null && mounted) {
          setState(() {
            userName = user.fullName.split(' ')[0];
          });
        }
      } catch (e) {
        // Keep default name
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header Section with Green Accent
            Container(
              color: theme.cardColor,
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      // Top Row with Profile Avatar, Greeting, and Icons
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Profile Avatar Circle (Left)
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      const UserProfileScreen(),
                                ),
                              );
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white,
                                  width: 3,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.1),
                                    blurRadius: 10,
                                    offset: const Offset(0, 3),
                                  ),
                                ],
                              ),
                              child: Consumer<AuthProvider>(
                                builder: (context, authProvider, _) {
                                  return CircleAvatar(
                                    radius: 28,
                                    backgroundColor: theme.cardColor,
                                    child:
                                        authProvider
                                                .currentUser
                                                ?.profileImageBytes !=
                                            null
                                        ? ClipOval(
                                            child: Image.memory(
                                              authProvider
                                                  .currentUser!
                                                  .profileImageBytes!,
                                              width: 56,
                                              height: 56,
                                              fit: BoxFit.cover,
                                            ),
                                          )
                                        : Text(
                                            userName.isNotEmpty
                                                ? userName[0].toUpperCase()
                                                : 'W',
                                            style: TextStyle(
                                              color: theme.colorScheme.primary,
                                              fontSize: 24,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                  );
                                },
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          // Greeting and Info (Middle)
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Hi, $userName 👋',
                                  style: TextStyle(
                                    color: theme.textTheme.titleLarge?.color,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(
                                      0xFF4CAF50,
                                    ).withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Icon(
                                        Icons.trending_down,
                                        size: 12,
                                        color: Color(0xFF4CAF50),
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        'Pending profit: -100.0% (10)',
                                        style: TextStyle(
                                          color:
                                              theme.textTheme.bodyLarge?.color,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),

                      // Weather Widget - Real-time weather updates
                      const WeatherWidget(city: 'Nairobi', isCompact: true),

                      const SizedBox(height: 24),

                      // Action Cards Container
                      Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: theme.cardColor.withValues(alpha: 0.7),
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(
                            color: theme.dividerColor.withValues(alpha: 0.5),
                            width: 1.5,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.1),
                              blurRadius: 20,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: GridView.count(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          crossAxisCount: 4,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                          childAspectRatio: 1.0,
                          children: [
                            _buildActionCard(
                              icon: Icons.library_books_outlined,
                              title: 'Resources',
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const EnhancedResourcesScreen(),
                                  ),
                                );
                              },
                            ),
                            _buildActionCard(
                              icon: Icons.folder_open,
                              title: 'Farm Records',
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const FarmRecordsScreen(),
                                  ),
                                );
                              },
                            ),
                            _buildActionCard(
                              icon: Icons.home_work_outlined,
                              title: 'Farm Details',
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const FarmDetailsScreen(),
                                  ),
                                );
                              },
                            ),
                            _buildActionCard(
                              icon: Icons.task_alt,
                              title: 'Tasks',
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const FarmTasksScreen(),
                                  ),
                                );
                              },
                            ),
                            // User-created cards
                            ...userCards.map(
                              (card) => _buildActionCard(
                                icon: IconData(
                                  card['iconCode'],
                                  fontFamily: 'MaterialIcons',
                                ),
                                title: card['title'],
                                onTap: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('${card['title']} opened!'),
                                    ),
                                  );
                                },
                                isUserCard: true,
                                onDelete: () => _deleteCard(card),
                                cardData: card,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Content Section
            Container(
              color: theme.scaffoldBackgroundColor,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Educational Content Section
                    const EducationalContentWidget(),

                    const SizedBox(height: 50),

                    // Copyright Footer - Simple Text
                    Center(
                      child: Text(
                        '© 2025 All Rights Reserved',
                        style: TextStyle(
                          color: theme.textTheme.bodyMedium?.color,
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionCard({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    bool isUserCard = false,
    VoidCallback? onDelete,
    Map<String, dynamic>? cardData,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor.withValues(alpha: 0.9),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: Theme.of(context).dividerColor.withValues(alpha: 0.6),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            children: [
              // Main content - centered
              Positioned.fill(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Icon(icon, size: 36, color: const Color(0xFF4CAF50)),
                      const SizedBox(height: 10),
                      Flexible(
                        child: Text(
                          title,
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Theme.of(
                              context,
                            ).textTheme.titleMedium?.color,
                            height: 1.3,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // Three-dot menu for user cards
              if (isUserCard && cardData != null)
                Positioned(
                  top: 4,
                  right: 4,
                  child: GestureDetector(
                    onTap: () => _showCardMenu(cardData),
                    child: Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(
                        Icons.more_horiz,
                        size: 14,
                        color: Colors.black54,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  void _deleteCard(Map<String, dynamic> card) {
    setState(() {
      userCards.remove(card);
    });
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('${card['title']} card deleted!')));
  }

  void _showCardMenu(Map<String, dynamic> card) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.edit),
              title: const Text('Edit Card'),
              onTap: () {
                Navigator.pop(context);
                _showEditCardDialog(card);
              },
            ),
            ListTile(
              leading: const Icon(Icons.delete, color: Colors.red),
              title: const Text(
                'Delete Card',
                style: TextStyle(color: Colors.red),
              ),
              onTap: () {
                Navigator.pop(context);
                _deleteCard(card);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showEditCardDialog(Map<String, dynamic> card) {
    final titleController = TextEditingController(text: card['title']);
    String selectedCardType = card['type'] ?? 'Analytics';

    final cardTypes = {
      'Analytics': Icons.analytics_outlined,
      'Inventory': Icons.inventory_outlined,
      'Livestock': Icons.pets_outlined,
      'Crops': Icons.eco_outlined,
      'Weather': Icons.wb_sunny_outlined,
      'Reports': Icons.assessment_outlined,
      'Calendar': Icons.calendar_today_outlined,
      'Notes': Icons.note_outlined,
      'Tools': Icons.build_outlined,
      'Market': Icons.store_outlined,
    };

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Edit Card'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: const InputDecoration(
                  labelText: 'Card Title',
                  hintText: 'e.g., My Analytics, Crop Monitor',
                ),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: selectedCardType,
                decoration: const InputDecoration(labelText: 'Card Type'),
                items: cardTypes.keys
                    .map(
                      (type) => DropdownMenuItem(
                        value: type,
                        child: Row(
                          children: [
                            Icon(cardTypes[type], size: 20),
                            const SizedBox(width: 8),
                            Text(type),
                          ],
                        ),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  setDialogState(() {
                    selectedCardType = value!;
                  });
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (titleController.text.isNotEmpty) {
                  setState(() {
                    card['title'] = titleController.text;
                    card['type'] = selectedCardType;
                    card['iconCode'] = cardTypes[selectedCardType]!.codePoint;
                  });
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${titleController.text} card updated!'),
                    ),
                  );
                }
              },
              child: const Text('Update'),
            ),
          ],
        ),
      ),
    );
  }

  // ignore: unused_element
  Widget _buildActivityCard(Map<String, dynamic> activity) {
    final financesProvider = Provider.of<FinancesProvider>(
      context,
      listen: false,
    );
    final completedAt = DateTime.parse(activity['completedAt']);
    final now = DateTime.now();
    final difference = now.difference(completedAt);

    String timeAgo;
    if (difference.inDays > 0) {
      timeAgo =
          '${difference.inDays} day${difference.inDays == 1 ? '' : 's'} ago';
    } else if (difference.inHours > 0) {
      timeAgo =
          '${difference.inHours} hour${difference.inHours == 1 ? '' : 's'} ago';
    } else if (difference.inMinutes > 0) {
      timeAgo =
          '${difference.inMinutes} minute${difference.inMinutes == 1 ? '' : 's'} ago';
    } else {
      timeAgo = 'Just now';
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        children: [
          // Activity Icon
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: financesProvider
                  .getActivityColor(activity['type'])
                  .withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Icon(
              financesProvider.getActivityIcon(activity['type']),
              color: financesProvider.getActivityColor(activity['type']),
              size: 20,
            ),
          ),

          const SizedBox(width: 12),

          // Activity Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  activity['taskName'],
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  activity['description'],
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  timeAgo,
                  style: TextStyle(fontSize: 11, color: Colors.grey[500]),
                ),
              ],
            ),
          ),

          // Delete Button
          IconButton(
            onPressed: () => _showDeleteActivityDialog(activity),
            icon: Icon(Icons.close, size: 16, color: Colors.grey[400]),
            constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
            padding: EdgeInsets.zero,
          ),
        ],
      ),
    );
  }

  // ignore: unused_element
  Widget _buildTaskActivityCard(Map<String, dynamic> task) {
    final taskProvider = Provider.of<TaskProvider>(context, listen: false);
    final taskDate = DateTime.parse(task['date']);
    final now = DateTime.now();
    final isCompleted = task['completed'] ?? false;

    String timeInfo;
    if (taskDate.isBefore(now) && !_isSameDay(taskDate, now)) {
      final difference = now.difference(taskDate);
      if (difference.inDays > 0) {
        timeInfo =
            '${difference.inDays} day${difference.inDays == 1 ? '' : 's'} ago';
      } else {
        timeInfo = 'Yesterday';
      }
    } else if (_isSameDay(taskDate, now)) {
      timeInfo = 'Today';
    } else {
      final difference = taskDate.difference(now);
      if (difference.inDays > 0) {
        timeInfo =
            'In ${difference.inDays} day${difference.inDays == 1 ? '' : 's'}';
      } else {
        timeInfo = 'Tomorrow';
      }
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isCompleted ? Colors.green[50] : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isCompleted ? Colors.green[200]! : Colors.green[200]!,
        ),
      ),
      child: Row(
        children: [
          // Task Icon
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: taskProvider
                  .getTaskColor(task['priority'] ?? 'medium')
                  .withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Icon(
              taskProvider.getTaskIcon(task['name']),
              color: taskProvider.getTaskColor(task['priority'] ?? 'medium'),
              size: 20,
            ),
          ),

          const SizedBox(width: 12),

          // Task Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        task['name'],
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                          decoration: isCompleted
                              ? TextDecoration.lineThrough
                              : null,
                        ),
                      ),
                    ),
                    if (isCompleted)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Text(
                          'Done',
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 2),
                if (task['description'] != null &&
                    task['description'].isNotEmpty)
                  Text(
                    task['description'],
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: taskProvider
                            .getTaskColor(task['priority'] ?? 'medium')
                            .withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        (task['priority'] ?? 'medium').toUpperCase(),
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: taskProvider.getTaskColor(
                            task['priority'] ?? 'medium',
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      timeInfo,
                      style: TextStyle(fontSize: 11, color: Colors.grey[500]),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Delete Button
          IconButton(
            onPressed: () => _showDeleteTaskDialog(task),
            icon: Icon(Icons.close, size: 16, color: Colors.grey[400]),
            constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
            padding: EdgeInsets.zero,
          ),
        ],
      ),
    );
  }

  bool _isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }

  void _showDeleteTaskDialog(Map<String, dynamic> task) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Remove Task'),
        content: Text('Remove "${task['name']}" from this week\'s activities?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final taskProvider = Provider.of<TaskProvider>(
                context,
                listen: false,
              );
              taskProvider.deleteTask(task['id']);
              Navigator.pop(context);
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('Task removed')));
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Remove', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _showDeleteActivityDialog(Map<String, dynamic> activity) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Remove Activity'),
        content: Text(
          'Remove "${activity['taskName']}" from this week\'s activities?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final financesProvider = Provider.of<FinancesProvider>(
                context,
                listen: false,
              );
              financesProvider.removeActivity(activity['id']);
              Navigator.pop(context);
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('Activity removed')));
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Remove', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
