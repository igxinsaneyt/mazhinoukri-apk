import 'package:hive/hive.dart';
import '../models/post_model.dart';
import '../../config/app_config.dart';

class CacheService {
  static const String postsBoxName = 'posts_cache';
  static const String categoriesBoxName = 'categories_cache';
  static const String bookmarksBoxName = 'bookmarks';
  static const String settingsBoxName = 'settings';

  // Initialize Hive boxes
  static Future<void> init() async {
    await Hive.openBox(postsBoxName);
    await Hive.openBox(categoriesBoxName);
    await Hive.openBox(bookmarksBoxName);
    await Hive.openBox(settingsBoxName);
  }

  // Posts Cache
  static Future<void> cachePosts(List<Post> posts, {String key = 'all_posts'}) async {
    final box = Hive.box(postsBoxName);
    final data = {
      'posts': posts.map((p) => p.toJson()).toList(),
      'timestamp': DateTime.now().millisecondsSinceEpoch,
    };
    await box.put(key, data);
  }

  static List<Post>? getCachedPosts({String key = 'all_posts'}) {
    final box = Hive.box(postsBoxName);
    final data = box.get(key);

    if (data == null) return null;

    final timestamp = data['timestamp'] as int;
    final cacheAge = DateTime.now().millisecondsSinceEpoch - timestamp;
    const expiryMillis = AppConfig.cacheExpiryHours * 60 * 60 * 1000;

    // Check if cache is expired
    if (cacheAge > expiryMillis) {
      box.delete(key);
      return null;
    }

    final List<dynamic> postsJson = data['posts'];
    return postsJson.map((json) => Post.fromJson(json)).toList();
  }

  // Single Post Cache
  static Future<void> cachePost(Post post) async {
    final box = Hive.box(postsBoxName);
    await box.put('post_${post.id}', {
      'post': post.toJson(),
      'timestamp': DateTime.now().millisecondsSinceEpoch,
    });
  }

  static Post? getCachedPost(int id) {
    final box = Hive.box(postsBoxName);
    final data = box.get('post_$id');

    if (data == null) return null;

    final timestamp = data['timestamp'] as int;
    final cacheAge = DateTime.now().millisecondsSinceEpoch - timestamp;
    const expiryMillis = AppConfig.cacheExpiryHours * 60 * 60 * 1000;

    if (cacheAge > expiryMillis) {
      box.delete('post_$id');
      return null;
    }

    return Post.fromJson(data['post']);
  }

  // Categories Cache
  static Future<void> cacheCategories(dynamic categories) async {
    final box = Hive.box(categoriesBoxName);
    await box.put('categories', {
      'data': categories,
      'timestamp': DateTime.now().millisecondsSinceEpoch,
    });
  }

  static dynamic getCachedCategories() {
    final box = Hive.box(categoriesBoxName);
    final data = box.get('categories');

    if (data == null) return null;

    final timestamp = data['timestamp'] as int;
    final cacheAge = DateTime.now().millisecondsSinceEpoch - timestamp;
    const expiryMillis = AppConfig.cacheExpiryHours * 60 * 60 * 1000;

    if (cacheAge > expiryMillis) {
      box.delete('categories');
      return null;
    }

    return data['data'];
  }

  // Bookmarks
  static Future<void> addBookmark(Post post) async {
    final box = Hive.box(bookmarksBoxName);
    await box.put(post.id.toString(), post.toJson());
  }

  static Future<void> removeBookmark(int postId) async {
    final box = Hive.box(bookmarksBoxName);
    await box.delete(postId.toString());
  }

  static bool isBookmarked(int postId) {
    final box = Hive.box(bookmarksBoxName);
    return box.containsKey(postId.toString());
  }

  static List<Post> getBookmarks() {
    final box = Hive.box(bookmarksBoxName);
    final bookmarks = <Post>[];

    for (var key in box.keys) {
      try {
        final json = box.get(key);
        bookmarks.add(Post.fromJson(json));
      } catch (e) {
        // Skip invalid entries
      }
    }

    // Sort by date (newest first)
    bookmarks.sort((a, b) => b.date.compareTo(a.date));
    return bookmarks;
  }

  // Settings
  static Future<void> saveSetting(String key, dynamic value) async {
    final box = Hive.box(settingsBoxName);
    await box.put(key, value);
  }

  static T? getSetting<T>(String key, {T? defaultValue}) {
    final box = Hive.box(settingsBoxName);
    return box.get(key, defaultValue: defaultValue) as T?;
  }

  // Dark Mode
  static Future<void> setDarkMode(bool isDark) async {
    await saveSetting('dark_mode', isDark);
  }

  static bool getDarkMode() {
    return getSetting<bool>('dark_mode', defaultValue: false) ?? false;
  }

  // Notifications
  static Future<void> setNotificationsEnabled(bool enabled) async {
    await saveSetting('notifications_enabled', enabled);
  }

  static bool getNotificationsEnabled() {
    return getSetting<bool>('notifications_enabled', defaultValue: true) ?? true;
  }

  // Clear all cache
  static Future<void> clearAllCache() async {
    await Hive.box(postsBoxName).clear();
    await Hive.box(categoriesBoxName).clear();
  }

  // Clear specific cache
  static Future<void> clearPostsCache() async {
    await Hive.box(postsBoxName).clear();
  }
}
