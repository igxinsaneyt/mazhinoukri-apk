import 'package:flutter/material.dart';
import '../models/category_model.dart';
import '../api/wordpress_api.dart';
import '../services/cache_service.dart';
import '../services/connectivity_service.dart';

class CategoryProvider with ChangeNotifier {
  final WordPressApi _api = WordPressApi();

  List<Category> _categories = [];
  bool _isLoading = false;
  String? _error;

  List<Category> get categories => _categories;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Fetch categories
  Future<void> fetchCategories() async {
    if (_isLoading) return;

    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Check connectivity
      final isConnected = await ConnectivityService.isConnected();

      if (!isConnected) {
        // Load from cache
        final cachedCategories = CacheService.getCachedCategories();
        if (cachedCategories != null) {
          _categories = (cachedCategories as List)
              .map((json) => Category.fromJson(json))
              .toList();
          _error = null;
        } else {
          _error = 'No internet connection';
        }
        _isLoading = false;
        notifyListeners();
        return;
      }

      // Fetch from API
      final fetchedCategories = await _api.fetchCategories();

      _categories = fetchedCategories;

      // Cache categories
      await CacheService.cacheCategories(
        fetchedCategories.map((c) => c.toJson()).toList(),
      );

      _error = null;
    } catch (e) {
      _error = e.toString();

      // Try to load from cache on error
      final cachedCategories = CacheService.getCachedCategories();
      if (cachedCategories != null) {
        _categories = (cachedCategories as List)
            .map((json) => Category.fromJson(json))
            .toList();
        _error = 'Showing cached data';
      }
    }

    _isLoading = false;
    notifyListeners();
  }

  // Get category by ID
  Category? getCategoryById(int id) {
    try {
      return _categories.firstWhere((cat) => cat.id == id);
    } catch (e) {
      return null;
    }
  }

  // Get category name by ID
  String getCategoryName(int id) {
    final category = getCategoryById(id);
    return category?.name ?? 'Uncategorized';
  }
}
