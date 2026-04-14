import 'package:flutter/material.dart';
import 'package:drcnsult/data/models/post_model.dart';
import 'package:drcnsult/core/utils/date_utils.dart';

class PostCard extends StatelessWidget {
  final PostModel post;

  const PostCard({super.key, required this.post});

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
            trailing: post.isPremium
                ? const Chip(
                    label: Text('Premium', style: TextStyle(fontSize: 10)),
                    backgroundColor: Colors.amber,
                    padding: EdgeInsets.symmetric(horizontal: 4),
                  )
                : null,
          ),
          // Content
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  post.title,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                if (post.content != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    post.content!,
                    style: Theme.of(context).textTheme.bodyMedium,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
                if (post.tags != null && post.tags!.isNotEmpty) ...[
                  const SizedBox(height: 12),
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
          const SizedBox(height: 12),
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
