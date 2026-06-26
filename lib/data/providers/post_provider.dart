import 'package:flutter/material.dart';
import '../models/post_model.dart';
import '../api/wordpress_api.dart';
import '../services/cache_service.dart';
import '../services/connectivity_service.dart';

class PostProvider with ChangeNotifier {
  final WordPressApi _api = WordPressApi();

  List<Post> _posts = [];
  List<Post> _bookmarkedPosts = [];
  bool _isLoading = false;
  bool _hasMore = true;
  int _currentPage = 1;
  String? _error;

  List<Post> get posts => _posts;
  List<Post> get bookmarkedPosts => _bookmarkedPosts;
  bool get isLoading => _isLoading;
  bool get hasMore => _hasMore;
  String? get error => _error;

  // Fetch posts with pagination
  Future<void> fetchPosts({
    bool refresh = false,
    int? categoryId,
    String? search,
  }) async {
    if (_isLoading) return;

    if (refresh) {
      _currentPage = 1;
      _posts.clear();
      _hasMore = true;
    }

    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Check connectivity with timeout — assume connected on failure
      bool isConnected = true;
      try {
        isConnected = await ConnectivityService.isConnected();
      } catch (_) {
        isConnected = true; // assume connected, let API call decide
      }

      if (!isConnected) {
        // Load from cache
        final cachedPosts = CacheService.getCachedPosts();
        if (cachedPosts != null && cachedPosts.isNotEmpty) {
          _posts = cachedPosts;
          _error = null;
        } else {
          _error = 'No internet connection. Please check your network.';
        }
        _isLoading = false;
        notifyListeners();
        return;
      }

      // Fetch from API with 15-second timeout
      final newPosts = await _api.fetchPosts(
        page: _currentPage,
        categoryId: categoryId,
        search: search,
      ).timeout(
        const Duration(seconds: 15),
        onTimeout: () => throw Exception('Request timed out. Please try again.'),
      );

      if (newPosts.isEmpty) {
        _hasMore = false;
      } else {
        if (refresh) {
          _posts = newPosts;
        } else {
          _posts.addAll(newPosts);
        }
        _currentPage++;

        // Cache posts
        await CacheService.cachePosts(_posts);
      }

      _error = null;
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');

      // Try to load from cache on error
      if (_posts.isEmpty) {
        final cachedPosts = CacheService.getCachedPosts();
        if (cachedPosts != null && cachedPosts.isNotEmpty) {
          _posts = cachedPosts;
          _error = 'Showing cached data (offline)';
        }
      }
    }

    _isLoading = false;
    notifyListeners();
  }

  // Load bookmarks
  void loadBookmarks() {
    _bookmarkedPosts = CacheService.getBookmarks();
    notifyListeners();
  }

  // Toggle bookmark
  Future<void> toggleBookmark(Post post) async {
    final isBookmarked = CacheService.isBookmarked(post.id);

    if (isBookmarked) {
      await CacheService.removeBookmark(post.id);
    } else {
      await CacheService.addBookmark(post);
    }

    loadBookmarks();
  }

  // Check if post is bookmarked
  bool isBookmarked(int postId) {
    return CacheService.isBookmarked(postId);
  }

  // Clear posts
  void clearPosts() {
    _posts.clear();
    _currentPage = 1;
    _hasMore = true;
    notifyListeners();
  }
}
