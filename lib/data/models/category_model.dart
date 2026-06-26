class Category {
  final int id;
  final String name;
  final String slug;
  final String description;
  final int count;
  final int parent;

  Category({
    required this.id,
    required this.name,
    required this.slug,
    required this.description,
    required this.count,
    required this.parent,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'] ?? 0,
      name: _decodeHtml(json['name'] ?? ''),
      slug: json['slug'] ?? '',
      description: _decodeHtml(json['description'] ?? ''),
      count: json['count'] ?? 0,
      parent: json['parent'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'slug': slug,
      'description': description,
      'count': count,
      'parent': parent,
    };
  }

  static String _decodeHtml(String text) {
    return text
        .replaceAll('&amp;', '&')
        .replaceAll('&lt;', '<')
        .replaceAll('&gt;', '>')
        .replaceAll('&quot;', '"')
        .replaceAll('&#039;', "'");
  }
}
