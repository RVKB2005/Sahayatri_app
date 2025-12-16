import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'api_client.dart';
import 'api_cache_service.dart';

class BackendApiService {
  // Backend API base URL - Update this to your deployed backend URL
  // For Android emulator: 'http://10.0.2.2:8100'
  // For physical device: Use your computer's local IP (run 'ipconfig' to find it)
  // For production: Use your deployed backend URL
  static const String _baseUrl = 'https://daniela-transindividual-jacklyn.ngrok-free.dev'; // Your computer's local IP
  
  // Cached API client instance
  static final ApiClient _apiClient = ApiClient(baseUrl: _baseUrl);
  static final ApiCacheService _cache = ApiCacheService();
  
  static String? _authToken;
  
  // Get stored auth token
  static Future<String?> getAuthToken() async {
    if (_authToken != null) return _authToken;
    final prefs = await SharedPreferences.getInstance();
    _authToken = prefs.getString('auth_token');
    return _authToken;
  }
  
  // Store auth token
  static Future<void> setAuthToken(String token) async {
    _authToken = token;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('auth_token', token);
  }
  
  // Clear auth token
  static Future<void> clearAuthToken() async {
    _authToken = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('auth_token');
  }
  
  // Get headers with auth token
  static Future<Map<String, String>> _getHeaders({bool requireAuth = false}) async {
    final headers = <String, String>{
      'Content-Type': 'application/json',
      'ngrok-skip-browser-warning': 'true',
    };
    
    if (requireAuth) {
      final token = await getAuthToken();
      if (token != null) {
        headers['Authorization'] = 'Bearer $token';
      }
    }
    
    return headers;
  }
  
  // User Registration (Sign Up)
  static Future<Map<String, dynamic>> createUser({
    required String name,
    required String email,
    required String gender,
    required String password,
  }) async {
    try {
      debugPrint('Creating user with email: $email');
      
      final headers = await _getHeaders();
      debugPrint('Headers: $headers');
      
      final body = jsonEncode({
        'name': name,
        'email': email,
        'gender': gender,
        'password': password,
      });
      debugPrint('Request body: $body');
      
      final response = await http.put(
        Uri.parse('$_baseUrl/user'),
        headers: headers,
        body: body,
      ).timeout(const Duration(seconds: 30));
      
      debugPrint('Create user response status: ${response.statusCode}');
      debugPrint('Create user response body: ${response.body}');
      
      if (response.body.isEmpty) {
        throw Exception('Empty response from server');
      }
      
      dynamic data;
      try {
        data = jsonDecode(response.body);
      } catch (jsonError) {
        debugPrint('JSON decode error: $jsonError');
        throw Exception('Invalid response format from server');
      }
      
      if (data is! Map<String, dynamic>) {
        throw Exception('Unexpected response type: ${data.runtimeType}');
      }
      
      if (response.statusCode == 200 && data['success'] == true) {
        return data;
      } else {
        final errorMsg = data['msg']?.toString() ?? 'Failed to create user';
        throw Exception(errorMsg);
      }
    } catch (e) {
      debugPrint('Create user error: $e');
      rethrow;
    }
  }
  
  // User Login (caches user data for offline access)
  static Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/user/login'),
        headers: await _getHeaders(),
        body: jsonEncode({
          'email': email,
          'password': password,
        }),
      ).timeout(const Duration(seconds: 30));
      
      debugPrint('Login response: ${response.statusCode} - ${response.body}');
      
      final data = jsonDecode(response.body);
      
      if (response.statusCode == 200 && data['success'] == true) {
        // Store the auth token if provided
        if (data['result'] != null && data['result']['token'] != null) {
          await setAuthToken(data['result']['token']);
        }
        // Cache the login response for offline user data access
        await _cache.saveResponse('cached_login_user', jsonEncode(data));
        return data;
      } else {
        final errorMsg = data['msg']?.toString() ?? 'Login failed';
        throw Exception(errorMsg);
      }
    } catch (e) {
      debugPrint('Login error: $e');
      rethrow;
    }
  }
  
  // Get cached login user data (for offline access)
  static Map<String, dynamic>? getCachedLoginUser() {
    final cached = _cache.getResponse('cached_login_user');
    if (cached != null) {
      return jsonDecode(cached) as Map<String, dynamic>;
    }
    return null;
  }
  
  // Get Current User (Protected, with offline cache)
  static Future<Map<String, dynamic>> getCurrentUser({bool forceRefresh = false}) async {
    try {
      final data = await _apiClient.getJson('/user/me', forceRefresh: forceRefresh, requireAuth: true);
      
      if (data['success'] == true) {
        return data;
      } else {
        throw Exception(data['msg'] ?? 'Failed to get user');
      }
    } catch (e) {
      debugPrint('Get current user error: $e');
      rethrow;
    }
  }
  
  // Get All Guides (with offline cache)
  static Future<List<Map<String, dynamic>>> getAllGuides({bool forceRefresh = false}) async {
    try {
      final data = await _apiClient.getJson('/guide', forceRefresh: forceRefresh);
      
      if (data['success'] == true) {
        final result = data['result'];
        if (result is List) {
          return List<Map<String, dynamic>>.from(result);
        }
        return [];
      } else {
        throw Exception(data['msg'] ?? 'Failed to fetch guides');
      }
    } catch (e) {
      debugPrint('Get all guides error: $e');
      rethrow;
    }
  }
  
  // Get Guide by ID (with offline cache)
  static Future<Map<String, dynamic>> getGuide(int id, {bool forceRefresh = false}) async {
    try {
      final data = await _apiClient.getJson('/guide/$id', forceRefresh: forceRefresh);
      
      if (data['success'] == true) {
        return data['result'] ?? {};
      } else {
        throw Exception(data['msg'] ?? 'Failed to fetch guide');
      }
    } catch (e) {
      debugPrint('Get guide error: $e');
      rethrow;
    }
  }
  
  // Create Guide Profile
  static Future<Map<String, dynamic>> createGuide({
    required String residentAddress,
    required String nativeAddress,
    required String sitesKnown,
    required String languages,
    required String motherTongue,
    String? profilePic,
  }) async {
    try {
      final response = await http.put(
        Uri.parse('$_baseUrl/guide'),
        headers: await _getHeaders(),
        body: jsonEncode({
          'resident_address': residentAddress,
          'native_address': nativeAddress,
          'sites_known': sitesKnown,
          'languages': languages,
          'mother_tongue': motherTongue,
          'profile_pic': profilePic ?? '',
        }),
      ).timeout(const Duration(seconds: 30));
      
      final data = jsonDecode(response.body);
      
      if (response.statusCode == 200 && data['success'] == true) {
        return data;
      } else {
        throw Exception(data['msg'] ?? 'Failed to create guide');
      }
    } catch (e) {
      debugPrint('Create guide error: $e');
      rethrow;
    }
  }
  
  // Get Tourist Destinations (with offline cache)
  static Future<List<Map<String, dynamic>>> getDestinations({bool forceRefresh = false}) async {
    try {
      final data = await _apiClient.getJson('/destination', forceRefresh: forceRefresh);
      debugPrint('Destinations response: $data');
      
      if (data['success'] == true) {
        final result = data['result']['destinations'];
        if (result is List) {
          return List<Map<String, dynamic>>.from(result);
        }
        return [];
      } else {
        throw Exception(data['msg'] ?? 'Failed to fetch destinations');
      }
    } catch (e) {
      debugPrint('Get destinations error: $e');
      rethrow;
    }
  }
  
  // Get Destination by ID (with offline cache)
  static Future<Map<String, dynamic>> getDestination(int id, {bool forceRefresh = false}) async {
    try {
      final data = await _apiClient.getJson('/destination/$id', forceRefresh: forceRefresh);
      
      if (data['success'] == true) {
        return data['result'] ?? {};
      } else {
        throw Exception(data['msg'] ?? 'Failed to fetch destination');
      }
    } catch (e) {
      debugPrint('Get destination error: $e');
      rethrow;
    }
  }

  // Clear all cached API data
  static Future<void> clearCache() async {
    await _cache.clearAll();
    debugPrint('API cache cleared');
  }

  // ==================== REVIEWS API ====================

  // Get reviews for a destination (with offline cache)
  // GET /destination/{destination_id}/reviews
  static Future<Map<String, dynamic>> getReviews(int destinationId, {bool forceRefresh = false}) async {
    try {
      final data = await _apiClient.getJson(
        '/destination/$destinationId/reviews',
        forceRefresh: forceRefresh,
        requireAuth: true,
      );

      if (data['success'] == true) {
        return data;
      } else {
        throw Exception(data['msg'] ?? 'Failed to fetch reviews');
      }
    } catch (e) {
      debugPrint('Get reviews error: $e');
      rethrow;
    }
  }

  // Create a new review
  // POST /reviews
  static Future<Map<String, dynamic>> createReview({
    required int destinationId,
    required int starRating,
    required String reviewText,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/reviews'),
        headers: await _getHeaders(requireAuth: true),
        body: jsonEncode({
          'destination_id': destinationId,
          'star_rating': starRating,
          'review_text': reviewText,
        }),
      ).timeout(const Duration(seconds: 30));

      debugPrint('Create review response: ${response.statusCode} - ${response.body}');
      
      final data = jsonDecode(response.body);

      // Accept 200, 201 status codes for successful creation
      if (response.statusCode == 200 || response.statusCode == 201) {
        if (data['success'] == true) {
          return data;
        }
      }
      
      // Handle specific error cases
      if (response.statusCode == 409) {
        throw Exception('You have already reviewed this destination');
      }
      
      throw Exception(data['msg'] ?? 'Failed to create review');
    } catch (e) {
      debugPrint('Create review error: $e');
      rethrow;
    }
  }

  // Update an existing review
  // PUT /reviews/{review_id}
  static Future<Map<String, dynamic>> updateReview({
    required int reviewId,
    required int starRating,
    required String reviewText,
  }) async {
    try {
      final response = await http.put(
        Uri.parse('$_baseUrl/reviews/$reviewId'),
        headers: await _getHeaders(requireAuth: true),
        body: jsonEncode({
          'star_rating': starRating,
          'review_text': reviewText,
        }),
      ).timeout(const Duration(seconds: 30));

      final data = jsonDecode(response.body);
      debugPrint('Update review response: $data');

      if (response.statusCode == 200 && data['success'] == true) {
        return data;
      } else {
        throw Exception(data['msg'] ?? 'Failed to update review');
      }
    } catch (e) {
      debugPrint('Update review error: $e');
      rethrow;
    }
  }

  // Delete a review
  // DELETE /reviews/{review_id}
  static Future<Map<String, dynamic>> deleteReview(int reviewId) async {
    try {
      final response = await http.delete(
        Uri.parse('$_baseUrl/reviews/$reviewId'),
        headers: await _getHeaders(requireAuth: true),
      ).timeout(const Duration(seconds: 30));

      final data = jsonDecode(response.body);
      debugPrint('Delete review response: $data');

      if (response.statusCode == 200 && data['success'] == true) {
        return data;
      } else {
        throw Exception(data['msg'] ?? 'Failed to delete review');
      }
    } catch (e) {
      debugPrint('Delete review error: $e');
      rethrow;
    }
  }

  // React to a review (like/dislike)
  // POST /reviews/{review_id}/react
  static Future<Map<String, dynamic>> reactToReview({
    required int reviewId,
    required bool isLike,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/reviews/$reviewId/react'),
        headers: await _getHeaders(requireAuth: true),
        body: jsonEncode({
          'is_like': isLike,
        }),
      ).timeout(const Duration(seconds: 30));

      final data = jsonDecode(response.body);
      debugPrint('React to review response: $data');

      if (response.statusCode == 200 && data['success'] == true) {
        return data;
      } else {
        throw Exception(data['msg'] ?? 'Failed to react to review');
      }
    } catch (e) {
      debugPrint('React to review error: $e');
      rethrow;
    }
  }

  // Get average rating for a destination (with offline cache)
  // GET /destination/{destination_id}/average-rating
  static Future<Map<String, dynamic>> getAverageRating(int destinationId, {bool forceRefresh = false}) async {
    try {
      final data = await _apiClient.getJson(
        '/destination/$destinationId/average-rating',
        forceRefresh: forceRefresh,
      );
      debugPrint('Average rating response: $data');

      if (data['success'] == true) {
        return data;
      } else {
        throw Exception(data['msg'] ?? 'Failed to fetch average rating');
      }
    } catch (e) {
      debugPrint('Get average rating error: $e');
      rethrow;
    }
  }

  // ==================== TRIP CONNECTIONS API ====================

  /// Helper to format DateTime to RFC3339 format with timezone (required by Go backend)
  static String _formatDateTimeForBackend(DateTime dt) {
    // Convert to UTC and format with 'Z' suffix for RFC3339 compliance
    final utc = dt.toUtc();
    return '${utc.year.toString().padLeft(4, '0')}-${utc.month.toString().padLeft(2, '0')}-${utc.day.toString().padLeft(2, '0')}T${utc.hour.toString().padLeft(2, '0')}:${utc.minute.toString().padLeft(2, '0')}:${utc.second.toString().padLeft(2, '0')}Z';
  }

  /// Create a new group trip
  /// POST /trips
  static Future<Map<String, dynamic>> createTrip({
    required int destinationId,
    required int maxMembers,
    required DateTime startTime,
    required DateTime endTime,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/trips'),
        headers: await _getHeaders(requireAuth: true),
        body: jsonEncode({
          'destination_id': destinationId,
          'max_members': maxMembers,
          'start_time': _formatDateTimeForBackend(startTime),
          'end_time': _formatDateTimeForBackend(endTime),
        }),
      ).timeout(const Duration(seconds: 30));

      debugPrint('Create trip response: ${response.statusCode} - ${response.body}');
      final data = jsonDecode(response.body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        if (data['success'] == true) {
          return data;
        }
      }
      throw Exception(data['msg'] ?? 'Failed to create trip');
    } catch (e) {
      debugPrint('Create trip error: $e');
      rethrow;
    }
  }

  /// Get all active trips (for all users to see)
  /// GET /trips/active
  static Future<List<Map<String, dynamic>>> getActiveTrips({bool forceRefresh = false}) async {
    try {
      final data = await _apiClient.getJson('/trips/active', forceRefresh: forceRefresh);
      debugPrint('Active trips response: $data');

      if (data['success'] == true) {
        final result = data['result'];
        if (result is List) {
          return List<Map<String, dynamic>>.from(result);
        }
        if (result != null && result['trips'] is List) {
          return List<Map<String, dynamic>>.from(result['trips']);
        }
        return [];
      } else {
        throw Exception(data['msg'] ?? 'Failed to fetch active trips');
      }
    } catch (e) {
      debugPrint('Get active trips error: $e');
      rethrow;
    }
  }

  /// Join a trip
  /// POST /trips/:trip_id/join
  static Future<Map<String, dynamic>> joinTrip(String tripId) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/trips/$tripId/join'),
        headers: await _getHeaders(requireAuth: true),
      ).timeout(const Duration(seconds: 30));

      debugPrint('Join trip response: ${response.statusCode} - ${response.body}');
      final data = jsonDecode(response.body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        if (data['success'] == true) {
          return data;
        }
      }
      
      // Handle specific error cases
      if (response.statusCode == 400) {
        throw Exception(data['msg'] ?? 'Cannot join this trip');
      }
      if (response.statusCode == 409) {
        throw Exception('You have already joined this trip');
      }
      
      throw Exception(data['msg'] ?? 'Failed to join trip');
    } catch (e) {
      debugPrint('Join trip error: $e');
      rethrow;
    }
  }

  /// Cancel a trip (creator only)
  /// PUT /trips/:trip_id/cancel
  static Future<Map<String, dynamic>> cancelTrip(String tripId) async {
    try {
      final response = await http.put(
        Uri.parse('$_baseUrl/trips/$tripId/cancel'),
        headers: await _getHeaders(requireAuth: true),
      ).timeout(const Duration(seconds: 30));

      debugPrint('Cancel trip response: ${response.statusCode} - ${response.body}');
      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        if (data['success'] == true) {
          return data;
        }
      }
      
      if (response.statusCode == 403) {
        throw Exception('Only the trip creator can cancel this trip');
      }
      
      throw Exception(data['msg'] ?? 'Failed to cancel trip');
    } catch (e) {
      debugPrint('Cancel trip error: $e');
      rethrow;
    }
  }

  /// Get trips created by current user
  /// GET /trips/my-created
  static Future<List<Map<String, dynamic>>> getMyCreatedTrips({bool forceRefresh = false}) async {
    try {
      final data = await _apiClient.getJson('/trips/my-created', forceRefresh: forceRefresh, requireAuth: true);
      debugPrint('My created trips response: $data');

      if (data['success'] == true) {
        final result = data['result'];
        if (result is List) {
          return List<Map<String, dynamic>>.from(result);
        }
        if (result != null && result['trips'] is List) {
          return List<Map<String, dynamic>>.from(result['trips']);
        }
        return [];
      } else {
        throw Exception(data['msg'] ?? 'Failed to fetch my created trips');
      }
    } catch (e) {
      debugPrint('Get my created trips error: $e');
      rethrow;
    }
  }

  /// Get trips joined by current user
  /// GET /trips/my-joined
  static Future<List<Map<String, dynamic>>> getMyJoinedTrips({bool forceRefresh = false}) async {
    try {
      final data = await _apiClient.getJson('/trips/my-joined', forceRefresh: forceRefresh, requireAuth: true);
      debugPrint('My joined trips response: $data');

      if (data['success'] == true) {
        final result = data['result'];
        if (result is List) {
          return List<Map<String, dynamic>>.from(result);
        }
        if (result != null && result['trips'] is List) {
          return List<Map<String, dynamic>>.from(result['trips']);
        }
        return [];
      } else {
        throw Exception(data['msg'] ?? 'Failed to fetch my joined trips');
      }
    } catch (e) {
      debugPrint('Get my joined trips error: $e');
      rethrow;
    }
  }
}
