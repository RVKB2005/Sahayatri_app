import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'api_cache_service.dart';

class ApiClient {
  final String baseUrl;
  final _cache = ApiCacheService();

  ApiClient({required this.baseUrl});

  // Get stored auth token
  Future<String?> _getAuthToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('auth_token');
  }

  // Build headers
  Future<Map<String, String>> _getHeaders({bool requireAuth = false}) async {
    final headers = <String, String>{
      'Content-Type': 'application/json',
      'ngrok-skip-browser-warning': 'true',
    };

    if (requireAuth) {
      final token = await _getAuthToken();
      if (token != null) {
        headers['Authorization'] = 'Bearer $token';
      }
    }

    return headers;
  }

  /// GET request with offline cache support
  Future<Map<String, dynamic>> getJson(
    String path, {
    Map<String, String>? queryParameters,
    bool forceRefresh = false,
    bool requireAuth = false,
  }) async {
    final uri = Uri.parse('$baseUrl$path').replace(queryParameters: queryParameters);
    final cacheKey = 'GET_${uri.toString()}';

    try {
      final res = await http.get(
        uri,
        headers: await _getHeaders(requireAuth: requireAuth),
      ).timeout(const Duration(seconds: 30));

      if (res.statusCode == 200) {
        await _cache.saveResponse(cacheKey, res.body);
        return jsonDecode(res.body) as Map<String, dynamic>;
      } else {
        // Non-200: try cached version
        if (!forceRefresh) {
          final cached = _cache.getResponse(cacheKey);
          if (cached != null) {
            debugPrint('Using cached data for $path (status: ${res.statusCode})');
            return jsonDecode(cached) as Map<String, dynamic>;
          }
        }
        throw Exception('GET $uri failed with status ${res.statusCode}');
      }
    } on SocketException catch (_) {
      // No internet: use cache
      final cached = _cache.getResponse(cacheKey);
      if (cached != null) {
        debugPrint('Offline: Using cached data for $path');
        return jsonDecode(cached) as Map<String, dynamic>;
      }
      rethrow;
    } catch (e) {
      // Other errors (timeout, etc.): try cache
      if (!forceRefresh) {
        final cached = _cache.getResponse(cacheKey);
        if (cached != null) {
          debugPrint('Error occurred, using cached data for $path: $e');
          return jsonDecode(cached) as Map<String, dynamic>;
        }
      }
      rethrow;
    }
  }

  /// POST request (optionally cache response)
  Future<Map<String, dynamic>> postJson(
    String path, {
    Map<String, dynamic>? body,
    bool cacheResponse = false,
    bool requireAuth = false,
  }) async {
    final uri = Uri.parse('$baseUrl$path');
    final cacheKey = 'POST_${uri.toString()}_${jsonEncode(body ?? {})}';

    try {
      final res = await http.post(
        uri,
        headers: await _getHeaders(requireAuth: requireAuth),
        body: jsonEncode(body ?? {}),
      ).timeout(const Duration(seconds: 30));

      if (res.statusCode >= 200 && res.statusCode < 300) {
        if (cacheResponse) {
          await _cache.saveResponse(cacheKey, res.body);
        }
        if (res.body.isEmpty) {
          return <String, dynamic>{};
        }
        return jsonDecode(res.body) as Map<String, dynamic>;
      } else {
        throw Exception('POST $uri failed with status ${res.statusCode}: ${res.body}');
      }
    } on SocketException catch (_) {
      if (cacheResponse) {
        final cached = _cache.getResponse(cacheKey);
        if (cached != null) {
          debugPrint('Offline: Using cached POST response for $path');
          return jsonDecode(cached) as Map<String, dynamic>;
        }
      }
      rethrow;
    }
  }

  /// PUT request (optionally cache response)
  Future<Map<String, dynamic>> putJson(
    String path, {
    Map<String, dynamic>? body,
    bool cacheResponse = false,
    bool requireAuth = false,
  }) async {
    final uri = Uri.parse('$baseUrl$path');

    final res = await http.put(
      uri,
      headers: await _getHeaders(requireAuth: requireAuth),
      body: jsonEncode(body ?? {}),
    ).timeout(const Duration(seconds: 30));

    if (res.statusCode >= 200 && res.statusCode < 300) {
      if (res.body.isEmpty) {
        return <String, dynamic>{};
      }
      return jsonDecode(res.body) as Map<String, dynamic>;
    } else {
      throw Exception('PUT $uri failed with status ${res.statusCode}: ${res.body}');
    }
  }
}
