class FieldContentCard {
  final String id;
  String title;
  String description;
  String? imageUrl;
  String? tag;
  CardType type;
  int priority;

  FieldContentCard({
    required this.id,
    required this.title,
    required this.description,
    this.imageUrl,
    this.tag,
    required this.type,
    this.priority = 0,
  });

  FieldContentCard copyWith({
    String? title,
    String? description,
    String? imageUrl,
    String? tag,
    CardType? type,
    int? priority,
  }) {
    return FieldContentCard(
      id: id,
      title: title ?? this.title,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      tag: tag ?? this.tag,
      type: type ?? this.type,
      priority: priority ?? this.priority,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'imageUrl': imageUrl,
      'tag': tag,
      'type': type.toString(),
      'priority': priority,
    };
  }

  factory FieldContentCard.fromJson(Map<String, dynamic> json) {
    return FieldContentCard(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      imageUrl: json['imageUrl'],
      tag: json['tag'],
      type: CardType.values.firstWhere(
        (e) => e.toString() == json['type'],
        orElse: () => CardType.standard,
      ),
      priority: json['priority'] ?? 0,
    );
  }
}

enum CardType { standard, imageBackground, quiz, featured }

enum FieldCategory { crops, animals, poultry }
