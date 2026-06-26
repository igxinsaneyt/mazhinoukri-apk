import 'package:flutter/material.dart';
import '../../data/api/wordpress_api.dart';
import '../../data/models/post_model.dart';
import 'post_card.dart';
import '../screens/post_detail_screen.dart';

class RelatedPosts extends StatefulWidget {
  final Post post;

  const RelatedPosts({super.key, required this.post});

  @override
  State<RelatedPosts> createState() => _RelatedPostsState();
}

class _RelatedPostsState extends State<RelatedPosts> {
  final WordPressApi _api = WordPressApi();
  List<Post> _relatedPosts = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadRelatedPosts();
  }

  Future<void> _loadRelatedPosts() async {
    if (widget.post.categories.isEmpty) {
      setState(() {
        _isLoading = false;
      });
      return;
    }

    try {
      final posts = await _api.fetchRelatedPosts(
        widget.post.id,
        widget.post.categories,
      );

      setState(() {
        _relatedPosts = posts;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_relatedPosts.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Divider(),
        const SizedBox(height: 16),
        Text(
          'Related Posts',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 16),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _relatedPosts.length,
          itemBuilder: (context, index) {
            final post = _relatedPosts[index];
            return PostCard(
              post: post,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PostDetailScreen(post: post),
                  ),
                );
              },
            );
          },
        ),
      ],
    );
  }
}
