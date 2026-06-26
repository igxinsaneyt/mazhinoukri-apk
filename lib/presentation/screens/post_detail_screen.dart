import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:html/parser.dart' as html_parser;
import 'package:html/dom.dart' as dom;
import 'package:flutter_html_table/flutter_html_table.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:provider/provider.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:timeago/timeago.dart' as timeago;
import '../../config/app_config.dart';
import '../../data/models/post_model.dart';
import '../../data/providers/post_provider.dart';
import '../../data/services/admob_service.dart';
import '../widgets/related_posts.dart';

class PostDetailScreen extends StatefulWidget {
  final Post post;

  const PostDetailScreen({super.key, required this.post});

  @override
  State<PostDetailScreen> createState() => _PostDetailScreenState();
}

class _PostDetailScreenState extends State<PostDetailScreen> {
  BannerAd? _bannerAd;
  bool _isBannerAdLoaded = false;
  bool _isBookmarked = false;

  @override
  void initState() {
    super.initState();
    _loadBannerAd();
    _checkBookmarkStatus();
    // Show interstitial ad
    AdMobService.showInterstitialAd();
  }

  void _loadBannerAd() {
    if (AppConfig.showBannerOnArticle) {
      AdMobService.loadBannerAd(
        onAdLoaded: (ad) {
          setState(() {
            _bannerAd = ad;
            _isBannerAdLoaded = true;
          });
        },
        onAdFailedToLoad: () {
          setState(() {
            _isBannerAdLoaded = false;
          });
        },
      );
    }
  }

  void _checkBookmarkStatus() {
    setState(() {
      _isBookmarked = context.read<PostProvider>().isBookmarked(widget.post.id);
    });
  }

  Future<void> _toggleBookmark() async {
    await context.read<PostProvider>().toggleBookmark(widget.post);
    _checkBookmarkStatus();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_isBookmarked ? 'Added to bookmarks' : 'Removed from bookmarks'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _sharePost() {
    Share.share(
      '${widget.post.title}\n\n${widget.post.link}',
      subject: widget.post.title,
    );
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  String _cleanHtmlContent(String htmlContent) {
    var document = html_parser.parse(htmlContent);
    var tables = document.querySelectorAll('table');
    for (var table in tables) {
      table.attributes.remove('style');
      table.attributes.remove('width');
      table.attributes.remove('height');
      table.attributes.remove('class');
      table.attributes.remove('border');
      table.attributes.remove('cellpadding');
      table.attributes.remove('cellspacing');

      int maxCols = 0;
      var rows = table.querySelectorAll('tr');
      for (var row in rows) {
        var cells = row.querySelectorAll('th, td');
        if (cells.length > maxCols) maxCols = cells.length;
      }

      if (maxCols > 0) {
        var colgroup = dom.Element.tag('colgroup');
        for (int i = 0; i < maxCols; i++) {
          var col = dom.Element.tag('col');
          col.attributes['width'] = '100%';
          colgroup.append(col);
        }
        table.nodes.insert(0, colgroup);
      }
    }

    var cellsAndRows = document.querySelectorAll('th, td, tr');
    for (var element in cellsAndRows) {
      element.attributes.remove('style');
      element.attributes.remove('width');
      element.attributes.remove('height');
    }

    return document.outerHtml
        .replaceAll(RegExp(r'<p>\s*&nbsp;\s*<\/p>'), '')
        .replaceAll(RegExp(r'<p>\s*<br\s*/?>\s*<\/p>'), '');
  }

  @override
  void dispose() {
    _bannerAd?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Post Details'),
        actions: [
          IconButton(
            icon: Icon(_isBookmarked ? Icons.bookmark : Icons.bookmark_border),
            onPressed: _toggleBookmark,
          ),
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: _sharePost,
          ),
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'open_browser') {
                _launchUrl(widget.post.link);
              } else if (value == 'copy_link') {
                // Copy link implementation
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'open_browser',
                child: Row(
                  children: [
                    Icon(Icons.open_in_browser),
                    SizedBox(width: 8),
                    Text('Open in Browser'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'copy_link',
                child: Row(
                  children: [
                    Icon(Icons.copy),
                    SizedBox(width: 8),
                    Text('Copy Link'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: ListView(
        children: [
          // Featured Image
          if (widget.post.featuredImage != null)
            Hero(
              tag: 'post_image_${widget.post.id}',
              child: Image.network(
                widget.post.featuredImage!,
                height: 250,
                width: double.infinity,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Container(
                    height: 250,
                    color: Colors.grey.shade100,
                    child: Center(
                      child: CircularProgressIndicator(
                        value: loadingProgress.expectedTotalBytes != null
                            ? loadingProgress.cumulativeBytesLoaded /
                                (loadingProgress.expectedTotalBytes ?? 1)
                            : null,
                        strokeWidth: 2,
                      ),
                    ),
                  );
                },
                errorBuilder: (context, error, stackTrace) => Container(
                  height: 250,
                  color: Colors.grey.shade100,
                  child: const Icon(Icons.image_not_supported, color: Colors.grey, size: 40),
                ),
              ),
            ),

          // Content
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title
                Text(
                  widget.post.title,
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        height: 1.3,
                      ),
                ),

                const SizedBox(height: 12),

                // Meta information
                Row(
                  children: [
                    Icon(
                      Icons.person_outline,
                      size: 16,
                      color: Colors.grey.shade600,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      widget.post.author,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(width: 16),
                    Icon(
                      Icons.access_time,
                      size: 16,
                      color: Colors.grey.shade600,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      timeago.format(widget.post.date),
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),

                const SizedBox(height: 16),
                const Divider(),
                const SizedBox(height: 16),

                // Content
                Html(
                  data: _cleanHtmlContent(widget.post.content),
                  extensions: const [
                    TableHtmlExtension(),
                  ],
                  style: {
                    'body': Style(
                      fontSize: FontSize(16),
                      lineHeight: const LineHeight(1.6),
                      margin: Margins.zero,
                      padding: HtmlPaddings.zero,
                    ),
                    'p': Style(
                      margin: Margins.only(bottom: 12),
                    ),
                    'h1': Style(
                      fontSize: FontSize(24),
                      fontWeight: FontWeight.bold,
                      margin: Margins.only(top: 16, bottom: 8),
                    ),
                    'h2': Style(
                      fontSize: FontSize(22),
                      fontWeight: FontWeight.bold,
                      margin: Margins.only(top: 16, bottom: 8),
                    ),
                    'h3': Style(
                      fontSize: FontSize(20),
                      fontWeight: FontWeight.bold,
                      margin: Margins.only(top: 16, bottom: 8),
                    ),
                    'img': Style(
                      width: Width(double.infinity),
                      margin: Margins.only(top: 8, bottom: 8),
                    ),
                    'ul': Style(
                      margin: Margins.only(left: 16, bottom: 16),
                    ),
                    'ol': Style(
                      margin: Margins.only(left: 16, bottom: 16),
                    ),
                    'table': Style(
                      border: Border.all(color: Colors.grey.shade300),
                      margin: Margins.only(top: 8, bottom: 16),
                    ),
                    'th': Style(
                      backgroundColor: Colors.grey.shade200,
                      padding: HtmlPaddings.all(8),
                    ),
                    'td': Style(
                      padding: HtmlPaddings.all(8),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                  },
                  onLinkTap: (url, attributes, element) {
                    if (url != null) {
                      _launchUrl(url);
                    }
                  },
                ),

                // Banner Ad
                if (_isBannerAdLoaded && _bannerAd != null)
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 24),
                    height: 60,
                    alignment: Alignment.center,
                    child: AdWidget(ad: _bannerAd!),
                  ),

                const SizedBox(height: 24),

                // Share buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton.icon(
                      onPressed: _sharePost,
                      icon: const Icon(Icons.share),
                      label: const Text('Share'),
                    ),
                    const SizedBox(width: 16),
                    ElevatedButton.icon(
                      onPressed: _toggleBookmark,
                      icon: Icon(_isBookmarked ? Icons.bookmark : Icons.bookmark_border),
                      label: Text(_isBookmarked ? 'Saved' : 'Save'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _isBookmarked ? AppConfig.accentColor : null,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 32),

                // Related Posts
                RelatedPosts(post: widget.post),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
