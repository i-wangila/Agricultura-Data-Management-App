class EducationalContent {
  final String id;
  final String title;
  final String category;
  final String shortDescription;
  final String fullContent;
  final String imageUrl;
  final String? youtubeUrl;
  final String? articleUrl;
  final String? source;
  final String author;
  final DateTime publishedDate;
  final int readTime;
  final List<String> tags;

  EducationalContent({
    required this.id,
    required this.title,
    required this.category,
    required this.shortDescription,
    required this.fullContent,
    required this.imageUrl,
    this.youtubeUrl,
    this.articleUrl,
    this.source,
    required this.author,
    required this.publishedDate,
    required this.readTime,
    required this.tags,
  });
}
