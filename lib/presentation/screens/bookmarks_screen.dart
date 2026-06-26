import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/providers/post_provider.dart';
import '../widgets/post_card.dart';
import 'post_detail_screen.dart';

class BookmarksScreen extends StatefulWidget {
  const BookmarksScreen({super.key});

  @override
  State<BookmarksScreen> createState() => _BookmarksScreenState();
}

class _BookmarksScreenState extends State<BookmarksScreen> {
  @override
  void initState() {
    super.initState();
    // Load bookmarks when screen opens
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PostProvider>().loadBookmarks();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bookmarks'),
      ),
      body: Consumer<PostProvider>(
        builder: (context, provider, child) {
          if (provider.bookmarkedPosts.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.bookmark_border,
                    size: 80,
                    color: Colors.grey.shade300,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No Bookmarks Yet',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Save posts to read them later',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: provider.bookmarkedPosts.length,
            itemBuilder: (context, index) {
              final post = provider.bookmarkedPosts[index];
              return PostCard(
                post: post,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PostDetailScreen(post: post),
                    ),
                  ).then((_) {
                    // Refresh bookmarks when returning
                    provider.loadBookmarks();
                  });
                },
              );
            },
          );
        },
      ),
    );
  }
}
