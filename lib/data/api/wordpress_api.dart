import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../config/app_config.dart';
import '../models/post_model.dart';
import '../models/category_model.dart';

class WordPressApi {
  final http.Client _client;

  WordPressApi({http.Client? client}) : _client = client ?? http.Client();

  // Fetch posts with pagination and filtering
  Future<List<Post>> fetchPosts({
    int page = 1,
    int perPage = 10,
    int? categoryId,
    String? search,
    String orderBy = 'date',
    String order = 'desc',
  }) async {
    try {
      final queryParams = {
        'page': page.toString(),
        'per_page': perPage.toString(),
        'orderby': orderBy,
        'order': order,
        '_embed': 'true',
      };

      if (categoryId != null && categoryId > 0) {
        queryParams['categories'] = categoryId.toString();
      }

      if (search != null && search.isNotEmpty) {
        queryParams['search'] = search;
      }

      final uri = Uri.parse(AppConfig.postsEndpoint).replace(
        queryParameters: queryParams,
      );

      final response = await _client.get(
        uri,
        headers: {'Accept': 'application/json'},
      ).timeout(const Duration(seconds: 30));

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => Post.fromJson(json)).toList();
      } else if (response.statusCode == 400 && page > 1) {
        // No more posts available
        return [];
      } else {
        throw Exception('Failed to load posts: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching posts: $e');
    }
  }

  // Fetch single post by ID
  Future<Post> fetchPostById(int id) async {
    try {
      final uri = Uri.parse('${AppConfig.postsEndpoint}/$id?_embed=true');

      final response = await _client.get(
        uri,
        headers: {'Accept': 'application/json'},
      ).timeout(const Duration(seconds: 30));

      if (response.statusCode == 200) {
        return Post.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to load post: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching post: $e');
    }
  }

  // Fetch categories
  Future<List<Category>> fetchCategories({
    int page = 1,
    int perPage = 100,
  }) async {
    try {
      final uri = Uri.parse(AppConfig.categoriesEndpoint).replace(
        queryParameters: {
          'page': page.toString(),
          'per_page': perPage.toString(),
          'orderby': 'count',
          'order': 'desc',
          'hide_empty': 'true',
        },
      );

      final response = await _client.get(
        uri,
        headers: {'Accept': 'application/json'},
      ).timeout(const Duration(seconds: 30));

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => Category.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load categories: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching categories: $e');
    }
  }

  // Fetch related posts by category
  Future<List<Post>> fetchRelatedPosts(int postId, List<int> categoryIds) async {
    if (categoryIds.isEmpty) return [];

    try {
      final uri = Uri.parse(AppConfig.postsEndpoint).replace(
        queryParameters: {
          'categories': categoryIds.join(','),
          'per_page': '6',
          'exclude': postId.toString(),
          '_embed': 'true',
        },
      );

      final response = await _client.get(
        uri,
        headers: {'Accept': 'application/json'},
      ).timeout(const Duration(seconds: 30));

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => Post.fromJson(json)).toList();
      } else {
        return [];
      }
    } catch (e) {
      return [];
    }
  }

  // Search posts
  Future<List<Post>> searchPosts(String query, {int page = 1}) async {
    return fetchPosts(
      page: page,
      perPage: AppConfig.postsPerPage,
      search: query,
    );
  }

  // Fetch featured posts (can be implemented using a specific category or tag)
  Future<List<Post>> fetchFeaturedPosts() async {
    try {
      final uri = Uri.parse(AppConfig.postsEndpoint).replace(
        queryParameters: {
          'per_page': '5',
          'orderby': 'date',
          'order': 'desc',
          '_embed': 'true',
          'sticky': 'true', // WordPress sticky posts
        },
      );

      final response = await _client.get(
        uri,
        headers: {'Accept': 'application/json'},
      ).timeout(const Duration(seconds: 30));

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        if (data.isNotEmpty) {
          return data.map((json) => Post.fromJson(json)).toList();
        }
      }

      // Fallback to latest posts if no sticky posts
      return fetchPosts(perPage: 5);
    } catch (e) {
      // Fallback to latest posts
      return fetchPosts(perPage: 5);
    }
  }
}
