enum PostType { blog, video }

class PostModel {
  final String id;
  final String authorId;
  final String? authorName;
  final String? authorImage;
  final String title;
  final String? content;
  final PostType type;
  final String? mediaUrl;
  final String? thumbnailUrl;
  final int? videoDuration; // in seconds
  final List<String>? tags;
  final int likesCount;
  final int commentsCount;
  final int sharesCount;
  final bool isPremium;
  final bool isLikedByMe;
  final DateTime createdAt;
  final DateTime? updatedAt;

  PostModel({
    required this.id,
    required this.authorId,
    this.authorName,
    this.authorImage,
    required this.title,
    this.content,
    required this.type,
    this.mediaUrl,
    this.thumbnailUrl,
    this.videoDuration,
    this.tags,
    this.likesCount = 0,
    this.commentsCount = 0,
    this.sharesCount = 0,
    this.isPremium = false,
    this.isLikedByMe = false,
    required this.createdAt,
    this.updatedAt,
  });

  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(
      id: json['id'] as String,
      authorId: json['author_id'] as String,
      authorName: json['author_name'] as String?,
      authorImage: json['author_image'] as String?,
      title: json['title'] as String,
      content: json['content'] as String?,
      type: json['type'] == 'video' ? PostType.video : PostType.blog,
      mediaUrl: json['media_url'] as String?,
      thumbnailUrl: json['thumbnail_url'] as String?,
      videoDuration: json['video_duration'] as int?,
      tags: (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList(),
      likesCount: json['likes_count'] as int? ?? 0,
      commentsCount: json['comments_count'] as int? ?? 0,
      sharesCount: json['shares_count'] as int? ?? 0,
      isPremium: json['is_premium'] as bool? ?? false,
      isLikedByMe: json['is_liked_by_me'] as bool? ?? false,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'author_id': authorId,
      'author_name': authorName,
      'author_image': authorImage,
      'title': title,
      'content': content,
      'type': type.name,
      'media_url': mediaUrl,
      'thumbnail_url': thumbnailUrl,
      'video_duration': videoDuration,
      'tags': tags,
      'likes_count': likesCount,
      'comments_count': commentsCount,
      'shares_count': sharesCount,
      'is_premium': isPremium,
      'is_liked_by_me': isLikedByMe,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  PostModel copyWith({
    String? id,
    String? authorId,
    String? authorName,
    String? authorImage,
    String? title,
    String? content,
    PostType? type,
    String? mediaUrl,
    String? thumbnailUrl,
    int? videoDuration,
    List<String>? tags,
    int? likesCount,
    int? commentsCount,
    int? sharesCount,
    bool? isPremium,
    bool? isLikedByMe,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return PostModel(
      id: id ?? this.id,
      authorId: authorId ?? this.authorId,
      authorName: authorName ?? this.authorName,
      authorImage: authorImage ?? this.authorImage,
      title: title ?? this.title,
      content: content ?? this.content,
      type: type ?? this.type,
      mediaUrl: mediaUrl ?? this.mediaUrl,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      videoDuration: videoDuration ?? this.videoDuration,
      tags: tags ?? this.tags,
      likesCount: likesCount ?? this.likesCount,
      commentsCount: commentsCount ?? this.commentsCount,
      sharesCount: sharesCount ?? this.sharesCount,
      isPremium: isPremium ?? this.isPremium,
      isLikedByMe: isLikedByMe ?? this.isLikedByMe,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
