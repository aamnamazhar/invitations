class Template {
  final String id;
  final String name;
  final String category;
  final String jsonLink;
  final String thumbnail;
  final String createdAt;
  final String updatedAt;

  Template({
    required this.id,
    required this.name,
    required this.category,
    required this.jsonLink,
    required this.thumbnail,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Template.fromJson(Map<String, dynamic> json) {
    return Template(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      category: json['category'] ?? '',
      jsonLink: "http://134.209.195.127${json['template_json_link'] ?? ''}",
      thumbnail: "http://134.209.195.127${json['thumbnail_link'] ?? ''}",
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
    );
  }
}
