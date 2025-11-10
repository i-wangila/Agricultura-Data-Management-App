class JournalEntryModel {
  final String journalTypeId;
  final DateTime date;
  final int? happinessLevel;
  final int? healthLevel;
  final int? energyLevel;
  final int? creativityLevel;
  final Map<String, bool> habits;
  final String selfCareMoments;
  final String gratitude;
  final String intention;
  final String accomplishments;
  final List<TodoItem> todoList;
  final String difficulties;
  final String tomorrowBetter;
  final String happyMemories;
  final String? happyMemoryImagePath;
  final List<FoodEntry> foodDiary;

  JournalEntryModel({
    required this.journalTypeId,
    required this.date,
    this.happinessLevel,
    this.healthLevel,
    this.energyLevel,
    this.creativityLevel,
    Map<String, bool>? habits,
    this.selfCareMoments = '',
    this.gratitude = '',
    this.intention = '',
    this.accomplishments = '',
    List<TodoItem>? todoList,
    this.difficulties = '',
    this.tomorrowBetter = '',
    this.happyMemories = '',
    this.happyMemoryImagePath,
    List<FoodEntry>? foodDiary,
  }) : habits = habits ?? {},
       todoList = todoList ?? [],
       foodDiary = foodDiary ?? [];

  Map<String, dynamic> toJson() {
    return {
      'journalTypeId': journalTypeId,
      'date': date.toIso8601String(),
      'happinessLevel': happinessLevel,
      'healthLevel': healthLevel,
      'energyLevel': energyLevel,
      'creativityLevel': creativityLevel,
      'habits': habits,
      'selfCareMoments': selfCareMoments,
      'gratitude': gratitude,
      'intention': intention,
      'accomplishments': accomplishments,
      'todoList': todoList.map((item) => item.toJson()).toList(),
      'difficulties': difficulties,
      'tomorrowBetter': tomorrowBetter,
      'happyMemories': happyMemories,
      'happyMemoryImagePath': happyMemoryImagePath,
      'foodDiary': foodDiary.map((entry) => entry.toJson()).toList(),
    };
  }

  factory JournalEntryModel.fromJson(Map<String, dynamic> json) {
    return JournalEntryModel(
      journalTypeId: json['journalTypeId'] as String,
      date: DateTime.parse(json['date'] as String),
      happinessLevel: json['happinessLevel'] as int?,
      healthLevel: json['healthLevel'] as int?,
      energyLevel: json['energyLevel'] as int?,
      creativityLevel: json['creativityLevel'] as int?,
      habits: Map<String, bool>.from(json['habits'] as Map? ?? {}),
      selfCareMoments: json['selfCareMoments'] as String? ?? '',
      gratitude: json['gratitude'] as String? ?? '',
      intention: json['intention'] as String? ?? '',
      accomplishments: json['accomplishments'] as String? ?? '',
      todoList:
          (json['todoList'] as List?)
              ?.map((item) => TodoItem.fromJson(item as Map<String, dynamic>))
              .toList() ??
          [],
      difficulties: json['difficulties'] as String? ?? '',
      tomorrowBetter: json['tomorrowBetter'] as String? ?? '',
      happyMemories: json['happyMemories'] as String? ?? '',
      happyMemoryImagePath: json['happyMemoryImagePath'] as String?,
      foodDiary:
          (json['foodDiary'] as List?)
              ?.map(
                (entry) => FoodEntry.fromJson(entry as Map<String, dynamic>),
              )
              .toList() ??
          [],
    );
  }

  JournalEntryModel copyWith({
    String? journalTypeId,
    DateTime? date,
    int? happinessLevel,
    int? healthLevel,
    int? energyLevel,
    int? creativityLevel,
    Map<String, bool>? habits,
    String? selfCareMoments,
    String? gratitude,
    String? intention,
    String? accomplishments,
    List<TodoItem>? todoList,
    String? difficulties,
    String? tomorrowBetter,
    String? happyMemories,
    String? happyMemoryImagePath,
    List<FoodEntry>? foodDiary,
  }) {
    return JournalEntryModel(
      journalTypeId: journalTypeId ?? this.journalTypeId,
      date: date ?? this.date,
      happinessLevel: happinessLevel ?? this.happinessLevel,
      healthLevel: healthLevel ?? this.healthLevel,
      energyLevel: energyLevel ?? this.energyLevel,
      creativityLevel: creativityLevel ?? this.creativityLevel,
      habits: habits ?? this.habits,
      selfCareMoments: selfCareMoments ?? this.selfCareMoments,
      gratitude: gratitude ?? this.gratitude,
      intention: intention ?? this.intention,
      accomplishments: accomplishments ?? this.accomplishments,
      todoList: todoList ?? this.todoList,
      difficulties: difficulties ?? this.difficulties,
      tomorrowBetter: tomorrowBetter ?? this.tomorrowBetter,
      happyMemories: happyMemories ?? this.happyMemories,
      happyMemoryImagePath: happyMemoryImagePath ?? this.happyMemoryImagePath,
      foodDiary: foodDiary ?? this.foodDiary,
    );
  }
}

class TodoItem {
  final String text;
  final bool isCompleted;

  TodoItem({required this.text, required this.isCompleted});

  Map<String, dynamic> toJson() {
    return {'text': text, 'isCompleted': isCompleted};
  }

  factory TodoItem.fromJson(Map<String, dynamic> json) {
    return TodoItem(
      text: json['text'] as String,
      isCompleted: json['isCompleted'] as bool,
    );
  }
}

class FoodEntry {
  final String meal;
  final String description;
  final int calories;

  FoodEntry({
    required this.meal,
    required this.description,
    required this.calories,
  });

  Map<String, dynamic> toJson() {
    return {'meal': meal, 'description': description, 'calories': calories};
  }

  factory FoodEntry.fromJson(Map<String, dynamic> json) {
    return FoodEntry(
      meal: json['meal'] as String,
      description: json['description'] as String,
      calories: json['calories'] as int,
    );
  }
}
