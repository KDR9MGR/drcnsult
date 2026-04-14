import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:drcnsult/data/models/user_model.dart';
import 'package:drcnsult/data/services/supabase_service.dart';
import 'package:drcnsult/core/constants/app_constants.dart';

class AuthProvider extends ChangeNotifier {
  UserModel? _currentUser;
  bool _isLoggedIn = false;
  bool _isLoading = false;
  bool _isInitialized = false;
  String? _errorMessage;

  UserModel? get currentUser => _currentUser;
  bool get isLoggedIn => _isLoggedIn;
  bool get isLoading => _isLoading;
  bool get isInitialized => _isInitialized;
  String? get errorMessage => _errorMessage;

  AuthProvider() {
    debugPrint('🔐 AuthProvider created');
    // Don't call async methods from constructor
    // Call initialize() explicitly when needed
  }

  /// Initialize auth state - call this explicitly
  Future<void> initialize() async {
    if (_isInitialized) return;

    debugPrint('🔐 Initializing AuthProvider...');
    await _loadUserFromStorage();
    _isInitialized = true;
    debugPrint('✅ AuthProvider initialized');
  }

  /// Load user from Supabase session on app start
  Future<void> _loadUserFromStorage() async {
    try {
      debugPrint('🔐 Loading user from Supabase...');

      // Check if user is logged in with Supabase
      final supabaseUser = SupabaseService.currentUser;

      if (supabaseUser != null) {
        debugPrint('✅ Found Supabase user: ${supabaseUser.email}');
        _isLoggedIn = true;

        // Load user profile from database
        final userProfile = await SupabaseService.getUserProfile(supabaseUser.id);

        if (userProfile != null) {
          debugPrint('✅ User profile loaded from database');
          _currentUser = userProfile;
        } else {
          debugPrint('⚠️ No profile found, creating new one...');
          // Create profile if it doesn't exist
          _currentUser = UserModel(
            id: supabaseUser.id,
            email: supabaseUser.email ?? '',
            name: supabaseUser.userMetadata?['name'] ?? 'User',
            userType: UserType.free,
            createdAt: DateTime.parse(supabaseUser.createdAt),
          );

          // Save to database
          await SupabaseService.createUserProfile(_currentUser!);
          debugPrint('✅ User profile created');
        }

        // Save to local storage
        await _saveUserToStorage();
        notifyListeners();
      } else {
        debugPrint('ℹ️ No Supabase user found');
      }
    } catch (e) {
      debugPrint('❌ Error loading user from storage: $e');
      _isLoggedIn = false;
      _currentUser = null;
    }
  }

  /// Login with email and password
  Future<bool> login(String email, String password) async {
    _setLoading(true);
    _errorMessage = null;

    try {
      // Sign in with Supabase
      final response = await SupabaseService.signIn(
        email: email,
        password: password,
      );

      if (response.user == null) {
        throw Exception('Login failed. Please check your credentials.');
      }

      // Load user profile
      final userProfile = await SupabaseService.getUserProfile(response.user!.id);

      if (userProfile != null) {
        _currentUser = userProfile;
      } else {
        // Create profile if doesn't exist
        _currentUser = UserModel(
          id: response.user!.id,
          email: response.user!.email ?? email,
          name: response.user!.userMetadata?['name'] ?? 'User',
          userType: UserType.free,
          createdAt: DateTime.parse(response.user!.createdAt),
        );

        await SupabaseService.createUserProfile(_currentUser!);
      }

      _isLoggedIn = true;

      // Save to local storage
      await _saveUserToStorage();

      _setLoading(false);
      return true;
    } catch (e) {
      _errorMessage = _extractErrorMessage(e);
      _setLoading(false);
      return false;
    }
  }

  /// Signup with email and password
  Future<bool> signup({
    required String email,
    required String password,
    required String name,
  }) async {
    _setLoading(true);
    _errorMessage = null;

    try {
      // Sign up with Supabase
      final response = await SupabaseService.signUp(
        email: email,
        password: password,
        metadata: {'name': name},
      );

      if (response.user == null) {
        throw Exception('Signup failed. Please try again.');
      }

      // Create user profile in database
      _currentUser = UserModel(
        id: response.user!.id,
        email: email,
        name: name,
        userType: UserType.free,
        createdAt: DateTime.now(),
      );

      await SupabaseService.createUserProfile(_currentUser!);

      _isLoggedIn = true;

      // Save to local storage
      await _saveUserToStorage();

      _setLoading(false);
      return true;
    } catch (e) {
      _errorMessage = _extractErrorMessage(e);
      _setLoading(false);
      return false;
    }
  }

  /// Logout
  Future<void> logout() async {
    try {
      await SupabaseService.signOut();

      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();

      _currentUser = null;
      _isLoggedIn = false;
      notifyListeners();
    } catch (e) {
      debugPrint('Error during logout: $e');
    }
  }

  /// Save user to local storage
  Future<void> _saveUserToStorage() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(AppConstants.keyIsLoggedIn, true);
    await prefs.setString(AppConstants.keyUserId, _currentUser!.id);
    await prefs.setString(AppConstants.keyUserType, _currentUser!.userType.name);
  }

  /// Update user profile
  Future<bool> updateProfile(UserModel updatedUser) async {
    _setLoading(true);

    try {
      // Update in Supabase
      final updates = {
        'name': updatedUser.name,
        'phone_number': updatedUser.phoneNumber,
        'age': updatedUser.age,
        'gender': updatedUser.gender,
        'medical_interests': updatedUser.medicalInterests,
        'profile_image': updatedUser.profileImage,
        'updated_at': DateTime.now().toIso8601String(),
      };

      await SupabaseService.updateUserProfile(_currentUser!.id, updates);

      _currentUser = updatedUser;
      await _saveUserToStorage();

      _setLoading(false);
      return true;
    } catch (e) {
      _errorMessage = _extractErrorMessage(e);
      _setLoading(false);
      return false;
    }
  }

  /// Reset password
  Future<bool> resetPassword(String email) async {
    _setLoading(true);
    _errorMessage = null;

    try {
      await SupabaseService.resetPassword(email);
      _setLoading(false);
      return true;
    } catch (e) {
      _errorMessage = _extractErrorMessage(e);
      _setLoading(false);
      return false;
    }
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  String _extractErrorMessage(dynamic error) {
    final errorString = error.toString();

    // Extract user-friendly messages from common Supabase errors
    if (errorString.contains('Invalid login credentials')) {
      return 'Invalid email or password. Please try again.';
    } else if (errorString.contains('User already registered')) {
      return 'This email is already registered. Please login instead.';
    } else if (errorString.contains('Email not confirmed')) {
      return 'Please confirm your email address before logging in.';
    } else if (errorString.contains('weak_password')) {
      return 'Password is too weak. Please use a stronger password.';
    } else if (errorString.contains('invalid_email')) {
      return 'Please enter a valid email address.';
    }

    return 'An error occurred. Please try again.';
  }
}
