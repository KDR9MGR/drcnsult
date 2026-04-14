import 'package:flutter/material.dart';
import 'package:drcnsult/data/models/post_model.dart';
import 'package:drcnsult/core/utils/date_utils.dart';

class VideoPostCard extends StatelessWidget {
  final PostModel post;

  const VideoPostCard({super.key, required this.post});

  String _formatDuration(int seconds) {
    final minutes = seconds ~/ 60;
    final remainingSeconds = seconds % 60;
    return '$minutes:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Author Info
          ListTile(
            leading: CircleAvatar(
              backgroundColor: Theme.of(context).primaryColor,
              child: Text(
                post.authorName?.substring(0, 1).toUpperCase() ?? 'D',
                style: const TextStyle(color: Colors.white),
              ),
            ),
            title: Text(
              post.authorName ?? 'Unknown',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            subtitle: Text(
              AppDateUtils.getRelativeTime(post.createdAt),
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
          // Video Thumbnail
          Stack(
            alignment: Alignment.center,
            children: [
              AspectRatio(
                aspectRatio: 16 / 9,
                child: Container(
                  color: Colors.grey[300],
                  child: post.thumbnailUrl != null
                      ? Image.network(
                          post.thumbnailUrl!,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return const Center(
                              child: Icon(Icons.video_library, size: 48),
                            );
                          },
                        )
                      : const Center(
                          child: Icon(Icons.video_library, size: 48),
                        ),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: Colors.black54,
                  borderRadius: BorderRadius.circular(30),
                ),
                padding: const EdgeInsets.all(12),
                child: const Icon(
                  Icons.play_arrow,
                  color: Colors.white,
                  size: 32,
                ),
              ),
              if (post.videoDuration != null)
                Positioned(
                  bottom: 8,
                  right: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.black87,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      _formatDuration(post.videoDuration!),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          // Title and Tags
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  post.title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                if (post.tags != null && post.tags!.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: post.tags!
                        .map((tag) => Chip(
                              label: Text(tag, style: const TextStyle(fontSize: 11)),
                              padding: const EdgeInsets.symmetric(horizontal: 8),
                            ))
                        .toList(),
                  ),
                ],
              ],
            ),
          ),
          // Action Buttons
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              children: [
                TextButton.icon(
                  onPressed: () {
                    // TODO: Implement like
                  },
                  icon: Icon(
                    post.isLikedByMe ? Icons.favorite : Icons.favorite_border,
                    color: post.isLikedByMe ? Colors.red : null,
                  ),
                  label: Text('${post.likesCount}'),
                ),
                TextButton.icon(
                  onPressed: () {
                    // TODO: Implement comment
                  },
                  icon: const Icon(Icons.comment_outlined),
                  label: Text('${post.commentsCount}'),
                ),
                TextButton.icon(
                  onPressed: () {
                    // TODO: Implement share
                  },
                  icon: const Icon(Icons.share_outlined),
                  label: Text('${post.sharesCount}'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
