class NewsItem {
  const NewsItem({
    required this.title,
    required this.summary,
    required this.category,
    required this.date,
    required this.content,
    required this.reflection,
    required this.imageUrl,
    required this.source,
    required this.readTime,
  });

  final String title;
  final String summary;
  final String category;
  final String date;
  final String content;
  final String reflection;
  final String imageUrl;
  final String source;
  final String readTime;
}

