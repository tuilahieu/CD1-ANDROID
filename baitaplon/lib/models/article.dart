class Article {
  final int id;
  final String title;
  final String summary;
  final String image;
  final String date;

  Article({
    required this.id,
    required this.title,
    required this.summary,
    required this.image,
    required this.date,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      id: json['id'],
      title: json['title'] ?? '',
      summary: json['summary'] ?? '',
      image: json['image_url'] ?? '',
      date: json['published_at'] ?? '',
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is Article && id == other.id;

  @override
  int get hashCode => id.hashCode;
}
