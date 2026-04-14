class ChatModel {
  final String id;
  final String userId;
  final String doctorId;
  final String? userName;
  final String? userImage;
  final String? doctorName;
  final String? doctorImage;
  final String? lastMessage;
  final DateTime? lastMessageTime;
  final int unreadCount;
  final bool isPriority; // Premium users get priority
  final bool isActive;
  final DateTime createdAt;
  final DateTime? updatedAt;

  ChatModel({
    required this.id,
    required this.userId,
    required this.doctorId,
    this.userName,
    this.userImage,
    this.doctorName,
    this.doctorImage,
    this.lastMessage,
    this.lastMessageTime,
    this.unreadCount = 0,
    this.isPriority = false,
    this.isActive = true,
    required this.createdAt,
    this.updatedAt,
  });

  factory ChatModel.fromJson(Map<String, dynamic> json) {
    return ChatModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      doctorId: json['doctor_id'] as String,
      userName: json['user_name'] as String?,
      userImage: json['user_image'] as String?,
      doctorName: json['doctor_name'] as String?,
      doctorImage: json['doctor_image'] as String?,
      lastMessage: json['last_message'] as String?,
      lastMessageTime: json['last_message_time'] != null
          ? DateTime.parse(json['last_message_time'] as String)
          : null,
      unreadCount: json['unread_count'] as int? ?? 0,
      isPriority: json['is_priority'] as bool? ?? false,
      isActive: json['is_active'] as bool? ?? true,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'doctor_id': doctorId,
      'user_name': userName,
      'user_image': userImage,
      'doctor_name': doctorName,
      'doctor_image': doctorImage,
      'last_message': lastMessage,
      'last_message_time': lastMessageTime?.toIso8601String(),
      'unread_count': unreadCount,
      'is_priority': isPriority,
      'is_active': isActive,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  ChatModel copyWith({
    String? id,
    String? userId,
    String? doctorId,
    String? userName,
    String? userImage,
    String? doctorName,
    String? doctorImage,
    String? lastMessage,
    DateTime? lastMessageTime,
    int? unreadCount,
    bool? isPriority,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ChatModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      doctorId: doctorId ?? this.doctorId,
      userName: userName ?? this.userName,
      userImage: userImage ?? this.userImage,
      doctorName: doctorName ?? this.doctorName,
      doctorImage: doctorImage ?? this.doctorImage,
      lastMessage: lastMessage ?? this.lastMessage,
      lastMessageTime: lastMessageTime ?? this.lastMessageTime,
      unreadCount: unreadCount ?? this.unreadCount,
      isPriority: isPriority ?? this.isPriority,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
