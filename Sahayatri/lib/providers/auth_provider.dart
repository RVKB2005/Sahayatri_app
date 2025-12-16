import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';
import '../services/backend_api_service.dart';

/// Custom exception for authentication errors
class AuthException implements Exception {
  final String message;
  final String? code;
  
  AuthException(this.message, {this.code});
  
  @override
  String toString() => message;
}

class AuthProvider with ChangeNotifier {
  UserModel? _user;
  bool _isLoading = false;

  UserModel? get user => _user;
  bool get isLoading => _isLoading;

  // Check auth state on app start
  Future<void> checkAuthState() async {
    try {
      _isLoading = true;
      notifyListeners();
      
      // First try to load from SharedPreferences for faster UI update
      await _loadUserFromPrefs();
      
      // Verify with backend if we have a token
      final token = await BackendApiService.getAuthToken();
      if (token != null && token.isNotEmpty) {
        try {
          // getCurrentUser now uses cache, so it works offline too
          final response = await BackendApiService.getCurrentUser();
          if (response['result'] != null) {
            final userData = response['result']['user'] ?? response['result'];
            _user = UserModel.fromBackendResponse(userData);
            await _saveUserToPrefs(_user!);
          }
        } catch (e) {
          debugPrint('Error verifying token with backend: $e');
          // If we have a cached user from SharedPreferences, keep using it (offline mode)
          // Only clear if we don't have any cached user data
          if (_user == null) {
            await BackendApiService.clearAuthToken();
          }
          // Otherwise keep the cached user - they can use the app offline
        }
      } else {
        _user = null;
      }
    } catch (e) {
      debugPrint('Error checking auth state: $e');
      // Don't clear user on error - keep cached data for offline use
      if (_user == null) {
        _user = null;
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> _saveUserToPrefs(UserModel user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user', jsonEncode(user.toJson()));
  }

  Future<void> _loadUserFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = prefs.getString('user');
    if (userJson != null) {
      _user = UserModel.fromJson(jsonDecode(userJson));
      notifyListeners();
    }
  }

  Future<void> signIn({required String email, required String password}) async {
    try {
      _isLoading = true;
      notifyListeners();
      
      final response = await BackendApiService.login(
        email: email,
        password: password,
      );
      
      if (response['result'] != null) {
        final userData = response['result']['user'] ?? response['result'];
        _user = UserModel.fromBackendResponse(userData);
        
        // Save to SharedPreferences
        try {
          await _saveUserToPrefs(_user!);
        } catch (e) {
          debugPrint('Error saving user to prefs: $e');
        }
      } else {
        throw AuthException('Invalid response from server');
      }

      notifyListeners();
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      
      if (e.toString().contains('Invalid credentials') || 
          e.toString().contains('wrong password') ||
          e.toString().contains('user not found')) {
        throw AuthException('Invalid email or password', code: 'invalid-credentials');
      } else if (e.toString().contains('too many')) {
        throw AuthException('Too many attempts. Please try again later.', code: 'too-many-requests');
      } else if (e.toString().contains('network') || e.toString().contains('connection')) {
        throw AuthException('Network error. Please check your connection.', code: 'network-error');
      }
      throw AuthException(e.toString());
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> signUp({
    required String email,
    required String password,
    required String fullName,
    required String userType,
    required String country,
  }) async {
    try {
      _isLoading = true;
      notifyListeners();
      
      // Determine gender (default to 'other' if not specified)
      const gender = 'other';
      
      final createResponse = await BackendApiService.createUser(
        name: fullName,
        email: email,
        gender: gender,
        password: password,
      );
      debugPrint('Create user response: $createResponse');
      
      // After successful registration, log in to get the token
      final loginResponse = await BackendApiService.login(
        email: email,
        password: password,
      );
      debugPrint('Login after signup response: $loginResponse');
      
      if (loginResponse['result'] != null) {
        final result = loginResponse['result'];
        // Handle both nested 'user' object and flat result
        final userData = result is Map && result.containsKey('user') 
            ? result['user'] 
            : result;
        
        _user = UserModel(
          uid: userData['id']?.toString() ?? '',
          email: email,
          fullName: fullName,
          userType: userType,
          country: country,
          createdAt: DateTime.now(),
          gender: gender,
          role: userData['role'] is int ? userData['role'] : null,
        );
        
        await _saveUserToPrefs(_user!);
      }
      
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      
      if (e.toString().contains('already exists') || e.toString().contains('duplicate')) {
        throw AuthException('An account with this email already exists', code: 'email-already-in-use');
      }
      throw AuthException(e.toString());
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> signOut() async {
    try {
      // Clear auth token
      await BackendApiService.clearAuthToken();
      
      _user = null;
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('user');
      notifyListeners();
    } catch (e) {
      debugPrint('Error during sign out: $e');
      rethrow;
    }
  }
}