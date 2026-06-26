class Post {
  final int id;
  final String title;
  final String content;
  final String excerpt;
  final String link;
  final DateTime date;
  final DateTime modified;
  final String? featuredImage;
  final List<int> categories;
  final List<int> tags;
  final String author;
  final int authorId;
  final int commentCount;
  final String slug;

  Post({
    required this.id,
    required this.title,
    required this.content,
    required this.excerpt,
    required this.link,
    required this.date,
    required this.modified,
    this.featuredImage,
    required this.categories,
    required this.tags,
    required this.author,
    required this.authorId,
    required this.commentCount,
    required this.slug,
  });

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['id'] ?? 0,
      title: _decodeHtml(json['title']?['rendered'] ?? ''),
      content: json['content']?['rendered'] ?? '',
      excerpt: _decodeHtml(json['excerpt']?['rendered'] ?? ''),
      link: json['link'] ?? '',
      date: DateTime.parse(json['date'] ?? DateTime.now().toIso8601String()),
      modified: DateTime.parse(json['modified'] ?? DateTime.now().toIso8601String()),
      featuredImage: json['_embedded']?['wp:featuredmedia']?[0]?['source_url'] ??
          json['better_featured_image']?['source_url'],
      categories: List<int>.from(json['categories'] ?? []),
      tags: List<int>.from(json['tags'] ?? []),
      author: json['_embedded']?['author']?[0]?['name'] ?? 'Admin',
      authorId: json['author'] ?? 0,
      commentCount: json['comment_count'] ?? 0,
      slug: json['slug'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': {'rendered': title},
      'content': {'rendered': content},
      'excerpt': {'rendered': excerpt},
      'link': link,
      'date': date.toIso8601String(),
      'modified': modified.toIso8601String(),
      'featured_image': featuredImage,
      'categories': categories,
      'tags': tags,
      'author_name': author,
      'author': authorId,
      'comment_count': commentCount,
      'slug': slug,
    };
  }

  static String _decodeHtml(String text) {
    return text
        .replaceAll('&amp;', '&')
        .replaceAll('&lt;', '<')
        .replaceAll('&gt;', '>')
        .replaceAll('&quot;', '"')
        .replaceAll('&#039;', "'")
        .replaceAll('&#8217;', "'")
        .replaceAll('&#8211;', '–')
        .replaceAll('&#8212;', '—');
  }
}
