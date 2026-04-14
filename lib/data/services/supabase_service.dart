import 'dart:io';
import 'dart:typed_data';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:drcnsult/data/models/user_model.dart';
import 'package:drcnsult/data/models/post_model.dart';
import 'package:drcnsult/data/models/chat_model.dart';
import 'package:drcnsult/data/models/message_model.dart';
import 'package:drcnsult/data/models/consultation_model.dart';

/// Supabase Service - Centralized Supabase operations
class SupabaseService {
  // Get Supabase client instance
  static SupabaseClient get client => Supabase.instance.client;

  // Auth helpers
  static User? get currentUser => client.auth.currentUser;
  static String? get currentUserId => currentUser?.id;
  static bool get isLoggedIn => currentUser != null;

  /// Authentication Methods

  /// Sign up with email and password
  static Future<AuthResponse> signUp({
    required String email,
    required String password,
    Map<String, dynamic>? metadata,
  }) async {
    return await client.auth.signUp(
      email: email,
      password: password,
      data: metadata,
    );
  }

  /// Sign in with email and password
  static Future<AuthResponse> signIn({
    required String email,
    required String password,
  }) async {
    return await client.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  /// Sign out
  static Future<void> signOut() async {
    await client.auth.signOut();
  }

  /// Reset password
  static Future<void> resetPassword(String email) async {
    await client.auth.resetPasswordForEmail(email);
  }

  /// Update user metadata
  static Future<UserResponse> updateUserMetadata(Map<String, dynamic> data) async {
    return await client.auth.updateUser(UserAttributes(data: data));
  }

  /// Database Methods - Users

  /// Get user profile
  static Future<UserModel?> getUserProfile(String userId) async {
    final response = await client
        .from('users')
        .select()
        .eq('id', userId)
        .maybeSingle();

    if (response == null) return null;
    return UserModel.fromJson(response);
  }

  /// Create user profile
  static Future<UserModel> createUserProfile(UserModel user) async {
    final response = await client
        .from('users')
        .insert(user.toJson())
        .select()
        .single();

    return UserModel.fromJson(response);
  }

  /// Update user profile
  static Future<UserModel> updateUserProfile(String userId, Map<String, dynamic> updates) async {
    final response = await client
        .from('users')
        .update(updates)
        .eq('id', userId)
        .select()
        .single();

    return UserModel.fromJson(response);
  }

  /// Database Methods - Posts

  /// Get posts (feed)
  static Future<List<PostModel>> getPosts({int limit = 20, int offset = 0}) async {
    final response = await client
        .from('posts')
        .select('''
          *,
          author:users!author_id(id, name, profile_image)
        ''')
        .order('created_at', ascending: false)
        .range(offset, offset + limit - 1);

    return (response as List).map((json) => PostModel.fromJson(json)).toList();
  }

  /// Get post by ID
  static Future<PostModel?> getPost(String postId) async {
    final response = await client
        .from('posts')
        .select('''
          *,
          author:users!author_id(id, name, profile_image)
        ''')
        .eq('id', postId)
        .maybeSingle();

    if (response == null) return null;
    return PostModel.fromJson(response);
  }

  /// Create post
  static Future<PostModel> createPost(PostModel post) async {
    final response = await client
        .from('posts')
        .insert(post.toJson())
        .select()
        .single();

    return PostModel.fromJson(response);
  }

  /// Like/Unlike post
  static Future<void> togglePostLike(String postId, bool isLiked) async {
    if (isLiked) {
      // Remove like
      await client
          .from('post_likes')
          .delete()
          .eq('post_id', postId)
          .eq('user_id', currentUserId!);
    } else {
      // Add like
      await client.from('post_likes').insert({
        'post_id': postId,
        'user_id': currentUserId,
      });
    }
  }

  /// Database Methods - Chats

  /// Get user chats
  static Future<List<ChatModel>> getUserChats(String userId) async {
    final response = await client
        .from('chats')
        .select('''
          *,
          doctor:users!doctor_id(id, name, profile_image),
          user:users!user_id(id, name, profile_image)
        ''')
        .or('user_id.eq.$userId,doctor_id.eq.$userId')
        .order('updated_at', ascending: false);

    return (response as List).map((json) => ChatModel.fromJson(json)).toList();
  }

  /// Get or create chat
  static Future<ChatModel> getOrCreateChat({
    required String userId,
    required String doctorId,
  }) async {
    // Try to get existing chat
    final existing = await client
        .from('chats')
        .select()
        .eq('user_id', userId)
        .eq('doctor_id', doctorId)
        .maybeSingle();

    if (existing != null) {
      return ChatModel.fromJson(existing);
    }

    // Create new chat
    final response = await client
        .from('chats')
        .insert({
          'user_id': userId,
          'doctor_id': doctorId,
          'created_at': DateTime.now().toIso8601String(),
        })
        .select()
        .single();

    return ChatModel.fromJson(response);
  }

  /// Get messages for a chat
  static Future<List<MessageModel>> getChatMessages(String chatId) async {
    final response = await client
        .from('messages')
        .select('''
          *,
          sender:users!sender_id(id, name, profile_image)
        ''')
        .eq('chat_id', chatId)
        .order('created_at', ascending: true);

    return (response as List).map((json) => MessageModel.fromJson(json)).toList();
  }

  /// Send message
  static Future<MessageModel> sendMessage(MessageModel message) async {
    final response = await client
        .from('messages')
        .insert(message.toJson())
        .select()
        .single();

    // Update chat's last message
    await client.from('chats').update({
      'last_message': message.content,
      'last_message_time': message.createdAt.toIso8601String(),
      'updated_at': DateTime.now().toIso8601String(),
    }).eq('id', message.chatId);

    return MessageModel.fromJson(response);
  }

  /// Subscribe to new messages (realtime)
  static RealtimeChannel subscribeToMessages(
    String chatId,
    Function(MessageModel) onMessage,
  ) {
    return client
        .channel('messages:$chatId')
        .onPostgresChanges(
          event: PostgresChangeEvent.insert,
          schema: 'public',
          table: 'messages',
          filter: PostgresChangeFilter(
            type: PostgresChangeFilterType.eq,
            column: 'chat_id',
            value: chatId,
          ),
          callback: (payload) {
            final message = MessageModel.fromJson(payload.newRecord);
            onMessage(message);
          },
        )
        .subscribe();
  }

  /// Database Methods - Consultations

  /// Get user consultations
  static Future<List<ConsultationModel>> getUserConsultations(String userId) async {
    final response = await client
        .from('consultations')
        .select('''
          *,
          doctor:users!doctor_id(id, name, profile_image)
        ''')
        .eq('user_id', userId)
        .order('created_at', ascending: false);

    return (response as List)
        .map((json) => ConsultationModel.fromJson(json))
        .toList();
  }

  /// Create consultation
  static Future<ConsultationModel> createConsultation(
    ConsultationModel consultation,
  ) async {
    final response = await client
        .from('consultations')
        .insert(consultation.toJson())
        .select()
        .single();

    return ConsultationModel.fromJson(response);
  }

  /// Update consultation
  static Future<ConsultationModel> updateConsultation(
    String consultationId,
    Map<String, dynamic> updates,
  ) async {
    final response = await client
        .from('consultations')
        .update(updates)
        .eq('id', consultationId)
        .select()
        .single();

    return ConsultationModel.fromJson(response);
  }

  /// Storage Methods

  /// Upload file to storage from File object
  static Future<String> uploadFile({
    required String bucket,
    required String path,
    required File file,
  }) async {
    final bytes = await file.readAsBytes();
    await client.storage.from(bucket).uploadBinary(path, Uint8List.fromList(bytes));
    return client.storage.from(bucket).getPublicUrl(path);
  }

  /// Upload file from bytes
  static Future<String> uploadFileBytes({
    required String bucket,
    required String path,
    required Uint8List bytes,
  }) async {
    await client.storage.from(bucket).uploadBinary(path, bytes);
    return client.storage.from(bucket).getPublicUrl(path);
  }

  /// Delete file
  static Future<void> deleteFile({
    required String bucket,
    required String path,
  }) async {
    await client.storage.from(bucket).remove([path]);
  }
}
