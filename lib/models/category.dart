class Category {
  final String id;
  final String name;
  final String thumbnail;
  final String url;
  final String version;

  Category({
    required this.id,
    required this.name,
    required this.thumbnail,
    required this.url,
    required this.version,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'] ?? '',
      name: json['name']?.split(',').first ?? '',
      thumbnail: json['category_thumbnail'] ?? '',
      url: json['category_url'] ?? '',
      version: json['version'] ?? '',
    );
  }
}
