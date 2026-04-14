import 'package:flutter/material.dart';
import 'package:drcnsult/data/models/post_model.dart';
import 'package:drcnsult/features/feed/presentation/widgets/post_card.dart';
import 'package:drcnsult/features/feed/presentation/widgets/video_post_card.dart';

class FeedScreen extends StatefulWidget {
  const FeedScreen({super.key});

  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen> with AutomaticKeepAliveClientMixin {
  final List<PostModel> _posts = [];
  bool _isLoading = false;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _loadPosts();
  }

  Future<void> _loadPosts() async {
    setState(() => _isLoading = true);

    // TODO: Replace with actual API call
    await Future.delayed(const Duration(seconds: 1));

    // Mock data
    final mockPosts = [
      PostModel(
        id: '1',
        authorId: 'doc1',
        authorName: 'Dr. Sarah Johnson',
        authorImage: null,
        title: '5 Essential Tips for Better Sleep',
        content: 'Getting quality sleep is crucial for your overall health. Here are 5 scientifically-backed tips to improve your sleep quality...',
        type: PostType.blog,
        tags: ['Sleep', 'Health', 'Wellness'],
        likesCount: 124,
        commentsCount: 15,
        createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      ),
      PostModel(
        id: '2',
        authorId: 'doc1',
        authorName: 'Dr. Michael Chen',
        authorImage: null,
        title: 'Quick Stretching Routine',
        content: 'Follow this 5-minute stretching routine',
        type: PostType.video,
        thumbnailUrl: 'https://via.placeholder.com/400x300',
        videoDuration: 300,
        tags: ['Exercise', 'Stretching'],
        likesCount: 89,
        commentsCount: 8,
        createdAt: DateTime.now().subtract(const Duration(hours: 5)),
      ),
      PostModel(
        id: '3',
        authorId: 'doc2',
        authorName: 'Dr. Emily Wilson',
        authorImage: null,
        title: 'Understanding Anxiety: A Guide',
        content: 'Anxiety is a common mental health condition. Learn about its symptoms, causes, and effective coping strategies...',
        type: PostType.blog,
        tags: ['Mental Health', 'Anxiety'],
        likesCount: 256,
        commentsCount: 42,
        isPremium: false,
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
      ),
    ];

    setState(() {
      _posts.addAll(mockPosts);
      _isLoading = false;
    });
  }

  Future<void> _refreshPosts() async {
    _posts.clear();
    await _loadPosts();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Health Feed'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              // TODO: Implement search
            },
          ),
        ],
      ),
      body: _isLoading && _posts.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _refreshPosts,
              child: _posts.isEmpty
                  ? const Center(
                      child: Text('No posts available'),
                    )
                  : ListView.builder(
                      itemCount: _posts.length,
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      itemBuilder: (context, index) {
                        final post = _posts[index];
                        if (post.type == PostType.video) {
                          return VideoPostCard(post: post);
                        }
                        return PostCard(post: post);
                      },
                    ),
            ),
    );
  }
}
