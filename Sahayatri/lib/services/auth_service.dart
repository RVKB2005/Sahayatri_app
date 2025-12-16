import '../models/user_model.dart';
import 'backend_api_service.dart';

class AuthService {
  // Check if user is logged in
  Future<bool> isLoggedIn() async {
    final token = await BackendApiService.getAuthToken();
    return token != null && token.isNotEmpty;
  }

  // Sign up
  Future<UserModel> signUp({
    required String email,
    required String password,
    required String fullName,
    required String userType,
    required String country,
  }) async {
    try {
      // Create user in backend
      await BackendApiService.createUser(
        name: fullName,
        email: email,
        gender: 'other',
        password: password,
      );

      // Login to get token and user data
      final loginResponse = await BackendApiService.login(
        email: email,
        password: password,
      );

      final userData = loginResponse['result']['user'] ?? loginResponse['result'];
      
      return UserModel(
        uid: userData['id']?.toString() ?? '',
        email: email,
        fullName: fullName,
        userType: userType,
        country: country,
        createdAt: DateTime.now(),
        gender: userData['gender'],
        role: userData['role'],
      );
    } catch (e) {
      throw Exception('Failed to sign up: $e');
    }
  }

  // Sign in
  Future<UserModel> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final response = await BackendApiService.login(
        email: email,
        password: password,
      );

      final userData = response['result']['user'] ?? response['result'];
      return UserModel.fromBackendResponse(userData);
    } catch (e) {
      throw Exception('Failed to sign in: $e');
    }
  }

  // Sign out
  Future<void> signOut() async {
    await BackendApiService.clearAuthToken();
  }
}