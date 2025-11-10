import 'package:flutter/material.dart';

class JournalScreen extends StatefulWidget {
  const JournalScreen({super.key});

  @override
  State<JournalScreen> createState() => _JournalScreenState();
}

class _JournalScreenState extends State<JournalScreen> {
  int selectedDay = 3;
  int selectedYear = 2025;
  int selectedMonth = 1; // 1 = January, 2 = February, etc.

  // Edit mode state
  bool isEditMode = false;

  // Text controllers for editable content
  late TextEditingController progressController;
  late TextEditingController happyMemoriesController;
  late TextEditingController foodDiaryController;
  late TextEditingController todoController;
  late TextEditingController gratefulController;

  // Tracker levels (1-5)
  Map<String, int> trackerLevels = {
    'HAPPINESS': 4,
    'HEALTH': 3,
    'ENERGY': 2,
    'CREATIVITY': 4,
  };

  // Habit states
  Map<String, bool> habitStates = {
    'WAKE UP EARLIER': true,
    'SLOW MOMENT': true,
    'ME TIME': true,
    'SLEEP': false,
    'MOOD:': false,
    'CONFIDENCE': false,
    'SKIN-CARE': true,
    '10K STEPS': true,
    'HEALTHY FOOD': false,
    'WATER': false,
  };

  @override
  void initState() {
    super.initState();
    // Initialize controllers with default content
    progressController = TextEditingController(
      text: 'Today I made progress on...',
    );
    happyMemoriesController = TextEditingController(
      text: 'Happy moments from today...',
    );
    foodDiaryController = TextEditingController(text: 'What I ate today...');
    todoController = TextEditingController(
      text: '• Task 1\n• Task 2\n• Task 3',
    );
    gratefulController = TextEditingController(
      text: '• I am grateful for...\n• Something that made me smile...',
    );
  }

  @override
  void dispose() {
    progressController.dispose();
    happyMemoriesController.dispose();
    foodDiaryController.dispose();
    todoController.dispose();
    gratefulController.dispose();
    super.dispose();
  }

  // Get number of days in the selected month
  int get daysInMonth {
    return DateTime(selectedYear, selectedMonth + 1, 0).day;
  }

  // Edit mode methods
  void _enableEditMode() {
    setState(() {
      isEditMode = true;
    });
  }

  void _saveChanges() {
    // Here you would typically save to a database or local storage
    // For now, we'll just show a success message and exit edit mode

    // Show loading indicator briefly
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Row(
          children: [
            SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
              ),
            ),
            SizedBox(width: 12),
            Text('Saving journal...'),
          ],
        ),
        backgroundColor: Colors.blue,
        duration: Duration(milliseconds: 800),
      ),
    );

    // Simulate save delay
    Future.delayed(const Duration(milliseconds: 800), () {
      if (mounted) {
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Row(
              children: [
                Icon(Icons.check_circle, color: Colors.white, size: 16),
                SizedBox(width: 8),
                Text('Journal saved successfully!'),
              ],
            ),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 2),
          ),
        );
        setState(() {
          isEditMode = false;
        });
      }
    });
  }

  void _cancelEdit() {
    // Show confirmation dialog
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Cancel Editing'),
          content: const Text(
            'Are you sure you want to cancel? Any unsaved changes will be lost.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Continue Editing'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                setState(() {
                  isEditMode = false;
                });
              },
              style: TextButton.styleFrom(foregroundColor: Colors.red),
              child: const Text('Discard Changes'),
            ),
          ],
        );
      },
    );
  }

  // Get month name
  String get monthName {
    const months = [
      'JANUARY',
      'FEBRUARY',
      'MARCH',
      'APRIL',
      'MAY',
      'JUNE',
      'JULY',
      'AUGUST',
      'SEPTEMBER',
      'OCTOBER',
      'NOVEMBER',
      'DECEMBER',
    ];
    return months[selectedMonth - 1];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: isEditMode
          ? const Color(0xFFF0F8FF)
          : const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
        actions: [
          if (isEditMode) ...[
            // Save button
            IconButton(
              onPressed: _saveChanges,
              icon: const Icon(Icons.save, size: 20),
              tooltip: 'Save',
              style: IconButton.styleFrom(
                backgroundColor: Colors.green.withValues(alpha: 0.1),
                foregroundColor: Colors.green,
              ),
            ),
            const SizedBox(width: 8),
            // Cancel button
            IconButton(
              onPressed: _cancelEdit,
              icon: const Icon(Icons.close, size: 20),
              tooltip: 'Cancel',
              style: IconButton.styleFrom(
                backgroundColor: Colors.red.withValues(alpha: 0.1),
                foregroundColor: Colors.red,
              ),
            ),
          ] else ...[
            // Edit button
            IconButton(
              onPressed: _enableEditMode,
              icon: const Icon(Icons.edit, size: 20),
              tooltip: 'Edit',
              style: IconButton.styleFrom(
                backgroundColor: Colors.blue.withValues(alpha: 0.1),
                foregroundColor: Colors.blue,
              ),
            ),
          ],
          const SizedBox(width: 16),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            _buildYearNavigation(),
            _buildTopBar(),
            _buildCalendar(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
                child: Column(
                  children: [
                    _buildDateDisplay(),
                    const SizedBox(height: 20),
                    _buildTrackers(),
                    const SizedBox(height: 20),
                    _buildHabits(),
                    const SizedBox(height: 16),
                    _buildTwoColumnSection(),
                    const SizedBox(height: 16),
                    _buildFullWidthSection('PROGRESS'),
                    const SizedBox(height: 16),
                    _buildHappyMemories(),
                    const SizedBox(height: 16),
                    _buildFoodDiary(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildYearNavigation() {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      color: theme.cardColor,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            icon: Icon(
              Icons.chevron_left,
              size: 24,
              color: theme.iconTheme.color,
            ),
            onPressed: () => setState(() => selectedYear--),
          ),
          Text(
            '$selectedYear',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: theme.textTheme.titleLarge?.color,
            ),
          ),
          IconButton(
            icon: Icon(
              Icons.chevron_right,
              size: 24,
              color: theme.iconTheme.color,
            ),
            onPressed: () => setState(() => selectedYear++),
          ),
        ],
      ),
    );
  }

  Widget _buildTopBar() {
    return const SizedBox.shrink();
  }

  Widget _buildCalendar() {
    final theme = Theme.of(context);
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(12, (index) {
                const monthLetters = [
                  'J',
                  'F',
                  'M',
                  'A',
                  'M',
                  'J',
                  'J',
                  'A',
                  'S',
                  'O',
                  'N',
                  'D',
                ];
                final monthNum = index + 1;
                final isSelected = monthNum == selectedMonth;
                return Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedMonth = monthNum;
                        if (selectedDay > daysInMonth) {
                          selectedDay = daysInMonth;
                        }
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? theme.colorScheme.primary
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        monthLetters[index],
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 11,
                          color: isSelected
                              ? Colors.white
                              : theme.textTheme.bodyMedium?.color,
                          fontWeight: isSelected
                              ? FontWeight.bold
                              : FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 6),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(daysInMonth, (index) {
                final day = index + 1;
                final isSelected = day == selectedDay;
                return Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => selectedDay = day),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? theme.colorScheme.primary
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        '$day',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 11,
                          color: isSelected
                              ? Colors.white
                              : theme.textTheme.bodyLarge?.color,
                          fontWeight: isSelected
                              ? FontWeight.w600
                              : FontWeight.normal,
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDateDisplay() {
    final theme = Theme.of(context);

    return Column(
      children: [
        Text(
          '$selectedDay',
          style: TextStyle(
            fontSize: 56,
            fontWeight: FontWeight.w300,
            color: theme.textTheme.displayLarge?.color,
          ),
        ),
        Text(
          monthName,
          style: TextStyle(
            fontSize: 12,
            color: theme.textTheme.bodyMedium?.color,
            letterSpacing: 2,
          ),
        ),
      ],
    );
  }

  Widget _buildTrackers() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildTracker('HAPPINESS', const Color(0xFFE8B4B8)),
        _buildTracker('HEALTH', const Color(0xFFC8D8C8)),
        _buildTracker('ENERGY', const Color(0xFFFFD4A8)),
        _buildTracker('CREATIVITY', const Color(0xFFB4C8D8)),
      ],
    );
  }

  Widget _buildTracker(String label, Color color) {
    final level = trackerLevels[label] ?? 0;

    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 9, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 6),
        Row(
          children: List.generate(5, (i) {
            return GestureDetector(
              onTap: () {
                setState(() {
                  // If clicking on the same level, set to 0, otherwise set to clicked level
                  trackerLevels[label] = (level == i + 1) ? 0 : i + 1;
                });
              },
              child: Container(
                width: 10,
                height: 10,
                margin: const EdgeInsets.symmetric(horizontal: 2),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: i < level ? color : Colors.white,
                  border: Border.all(color: color, width: 1.5),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _buildHabits() {
    final habits = [
      'WAKE UP EARLIER',
      'SLOW MOMENT',
      'ME TIME',
      'SLEEP',
      'MOOD:',
      'CONFIDENCE',
      'SKIN-CARE',
      '10K STEPS',
      'HEALTHY FOOD',
      'WATER',
    ];

    return Column(
      children: [
        Row(
          children: habits
              .sublist(0, 5)
              .map((h) => Expanded(child: _buildHabit(h)))
              .toList(),
        ),
        const SizedBox(height: 10),
        Row(
          children: habits
              .sublist(5, 10)
              .map((h) => Expanded(child: _buildHabit(h)))
              .toList(),
        ),
      ],
    );
  }

  Widget _buildHabit(String label) {
    final checked = habitStates[label] ?? false;
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: () {
        setState(() {
          habitStates[label] = !checked;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 4),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              checked ? Icons.check_box : Icons.check_box_outline_blank,
              size: 18,
              color: checked
                  ? Colors.green[700]
                  : theme.iconTheme.color?.withValues(alpha: 0.6),
            ),
            const SizedBox(width: 4),
            Flexible(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 8,
                  color: theme.textTheme.bodyMedium?.color,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTwoColumnSection() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            children: [
              _buildLinedCard('FEEDBACK', const Color(0xFFE8D4C4), 120, null),
              const SizedBox(height: 16),
              _buildLinedCard(
                'TODAY\'S INTENTION',
                const Color(0xFFE8C4C4),
                100,
                null,
              ),
              const SizedBox(height: 16),
              _buildToDoList(),
            ],
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            children: [
              _buildLinedCard(
                'I\'M GRATEFUL FOR',
                const Color(0xFFE8E8D4),
                120,
                gratefulController,
              ),
              const SizedBox(height: 16),
              _buildLinedCard(
                'ACCOMPLISHMENTS',
                const Color(0xFFD8E8E8),
                100,
                null,
              ),
              const SizedBox(height: 16),
              _buildLinedCard(
                'DIFFICULTIES',
                const Color(0xFFE8C4B4),
                100,
                null,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLinedCard(
    String title,
    Color headerColor,
    double height,
    TextEditingController? controller,
  ) {
    final theme = Theme.of(context);

    return Container(
      height: height,
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: theme.dividerColor),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: headerColor,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(6),
                topRight: Radius.circular(6),
              ),
            ),
            child: Row(
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                    color: theme.textTheme.titleMedium?.color,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Stack(
              children: [
                // Horizontal lines background
                Positioned.fill(
                  child: CustomPaint(painter: LinedPainter(isDark: false)),
                ),
                // Text field on top
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: TextField(
                    controller: controller,
                    maxLines: null,
                    expands: true,
                    enabled: controller != null ? isEditMode : false,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: isEditMode && controller != null
                          ? 'Write here...'
                          : '',
                      hintStyle: TextStyle(color: theme.hintColor),
                    ),
                    style: TextStyle(
                      fontSize: 10,
                      height: 1.8,
                      color: (controller != null && isEditMode)
                          ? theme.textTheme.bodyLarge?.color
                          : theme.textTheme.bodyMedium?.color,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildToDoList() {
    final theme = Theme.of(context);

    return Container(
      height: 160,
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: theme.dividerColor),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFE8C4C4),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(6),
                topRight: Radius.circular(6),
              ),
            ),
            child: Row(
              children: [
                Text(
                  'TO DO LIST',
                  style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                    color: theme.textTheme.titleMedium?.color,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: TextField(
                controller: todoController,
                maxLines: null,
                expands: true,
                enabled: isEditMode,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: isEditMode ? 'Add your tasks here...' : '',
                  hintStyle: TextStyle(color: theme.hintColor),
                ),
                style: TextStyle(
                  fontSize: 10,
                  height: 1.8,
                  color: isEditMode
                      ? theme.textTheme.bodyLarge?.color
                      : theme.textTheme.bodyMedium?.color,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFullWidthSection(String title) {
    final theme = Theme.of(context);

    return Container(
      height: 100,
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: theme.dividerColor),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFE8E8E8),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(6),
                topRight: Radius.circular(6),
              ),
            ),
            child: Row(
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                    color: theme.textTheme.titleMedium?.color,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: TextField(
                controller: progressController,
                maxLines: null,
                expands: true,
                enabled: isEditMode,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: isEditMode ? 'Write about your progress...' : '',
                  hintStyle: TextStyle(color: theme.hintColor),
                ),
                style: TextStyle(
                  fontSize: 10,
                  height: 1.8,
                  color: isEditMode
                      ? theme.textTheme.bodyLarge?.color
                      : theme.textTheme.bodyMedium?.color,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHappyMemories() {
    final theme = Theme.of(context);

    return Container(
      height: 180,
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: theme.dividerColor),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFE8C4C4),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(6),
                topRight: Radius.circular(6),
              ),
            ),
            child: Row(
              children: [
                Text(
                  'ACTION PLAN',
                  style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                    color: theme.textTheme.titleMedium?.color,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: TextField(
                controller: happyMemoriesController,
                maxLines: null,
                expands: true,
                enabled: isEditMode,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: isEditMode ? 'Write your action plan...' : '',
                  hintStyle: TextStyle(color: theme.hintColor),
                ),
                style: TextStyle(
                  fontSize: 10,
                  height: 1.8,
                  color: isEditMode
                      ? theme.textTheme.bodyLarge?.color
                      : theme.textTheme.bodyMedium?.color,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFoodDiary() {
    final theme = Theme.of(context);

    return Container(
      height: 200,
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: theme.dividerColor),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFE8E8E8),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(6),
                topRight: Radius.circular(6),
              ),
            ),
            child: Row(
              children: [
                Text(
                  'SUMMARY',
                  style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                    color: theme.textTheme.titleMedium?.color,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Stack(
              children: [
                // Horizontal lines background
                Positioned.fill(
                  child: CustomPaint(painter: LinedPainter(isDark: false)),
                ),
                // Text field on top
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: TextField(
                    controller: foodDiaryController,
                    maxLines: null,
                    expands: true,
                    enabled: isEditMode,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: isEditMode ? 'Write your daily summary...' : '',
                      hintStyle: TextStyle(color: theme.hintColor),
                    ),
                    style: TextStyle(
                      fontSize: 10,
                      height: 1.8,
                      color: isEditMode
                          ? theme.textTheme.bodyLarge?.color
                          : theme.textTheme.bodyMedium?.color,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Custom painter for horizontal lines
class LinedPainter extends CustomPainter {
  final bool isDark;

  LinedPainter({this.isDark = false});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = isDark ? Colors.grey[700]! : Colors.grey[300]!
      ..strokeWidth = 0.5;

    const lineSpacing = 18.0; // Match text height
    final startY = 10.0 + 9.0; // Padding + half line height

    for (double y = startY; y < size.height; y += lineSpacing) {
      canvas.drawLine(Offset(10, y), Offset(size.width - 10, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
