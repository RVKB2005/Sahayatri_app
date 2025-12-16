import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:sahayatri/models/guide_application_model.dart';
import 'backend_api_service.dart';

class GuideCertificationService {
  static const String _baseUrl =
      'https://daniela-transindividual-jacklyn.ngrok-free.dev';

  /// Submit guide application with documents
  /// POST /api/guide/apply
  static Future<Map<String, dynamic>> submitApplication({
    required String name,
    required String email,
    required String phone,
    required String location,
    required int experience,
    required int touristsServed,
    required double rating,
    required List<String> languages,
    required String walletAddress,
    File? idProof,
    File? certificate,
    File? experienceProof,
    File? photoIntro,
  }) async {
    try {
      final token = await BackendApiService.getAuthToken();
      if (token == null) {
        throw Exception('Not authenticated. Please login first.');
      }

      debugPrint('Submitting guide application to: $_baseUrl/api/guide/apply');

      final request = http.MultipartRequest(
        'POST',
        Uri.parse('$_baseUrl/api/guide/apply'),
      );

      // Add headers
      request.headers['Authorization'] = 'Bearer $token';
      request.headers['ngrok-skip-browser-warning'] = 'true';

      // Add form fields
      request.fields['name'] = name;
      request.fields['email'] = email;
      request.fields['phone'] = phone;
      request.fields['location'] = location;
      request.fields['experience'] = experience.toString();
      request.fields['tourists_served'] = touristsServed.toString();
      request.fields['rating'] = rating.toString();
      request.fields['languages'] = jsonEncode(languages);
      request.fields['wallet_address'] = walletAddress;

      // Add files if provided
      if (idProof != null && await idProof.exists()) {
        request.files.add(await http.MultipartFile.fromPath(
          'id_proof',
          idProof.path,
        ));
      }
      if (certificate != null && await certificate.exists()) {
        request.files.add(await http.MultipartFile.fromPath(
          'certificate',
          certificate.path,
        ));
      }
      if (experienceProof != null && await experienceProof.exists()) {
        request.files.add(await http.MultipartFile.fromPath(
          'experience_proof',
          experienceProof.path,
        ));
      }
      if (photoIntro != null && await photoIntro.exists()) {
        request.files.add(await http.MultipartFile.fromPath(
          'photo_intro',
          photoIntro.path,
        ));
      }

      debugPrint('Request fields: ${request.fields}');
      debugPrint('Request files count: ${request.files.length}');

      final streamedResponse = await request.send().timeout(
            const Duration(seconds: 60),
          );
      final response = await http.Response.fromStream(streamedResponse);

      debugPrint(
          'Submit application response: ${response.statusCode} - ${response.body}');

      // Handle non-JSON responses
      if (response.statusCode == 404) {
        throw Exception(
            'Guide application API not found. Please ensure backend is running.');
      }

      if (response.body.isEmpty) {
        throw Exception('Empty response from server');
      }

      dynamic data;
      try {
        data = jsonDecode(response.body);
      } catch (e) {
        debugPrint('JSON parse error: $e');
        throw Exception('Invalid response: ${response.body}');
      }

      if (response.statusCode == 200 || response.statusCode == 201) {
        if (data['success'] == true) {
          return data;
        }
      }

      throw Exception(
          data['msg']?.toString() ?? 'Failed to submit application');
    } catch (e) {
      debugPrint('Submit application error: $e');
      rethrow;
    }
  }

  /// Get current user's guide application
  /// GET /api/guide/my-application
  static Future<GuideApplication?> getMyApplication() async {
    try {
      final token = await BackendApiService.getAuthToken();
      if (token == null) {
        throw Exception('Not authenticated. Please login first.');
      }

      debugPrint('Getting my application from: $_baseUrl/api/guide/my-application');

      final response = await http.get(
        Uri.parse('$_baseUrl/api/guide/my-application'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
          'ngrok-skip-browser-warning': 'true',
        },
      ).timeout(const Duration(seconds: 30));

      debugPrint(
          'Get my application response: ${response.statusCode} - ${response.body}');

      // 404 means no application found
      if (response.statusCode == 404) {
        return null;
      }

      if (response.body.isEmpty) {
        return null;
      }

      dynamic data;
      try {
        data = jsonDecode(response.body);
      } catch (e) {
        debugPrint('JSON parse error: $e');
        return null;
      }

      // Check for "application not found" message
      if (data['success'] == false) {
        final msg = data['msg']?.toString().toLowerCase() ?? '';
        if (msg.contains('not found')) {
          return null;
        }
        throw Exception(data['msg'] ?? 'Failed to fetch application');
      }

      if (response.statusCode == 200 && data['success'] == true) {
        return GuideApplication.fromJson(data['result']);
      }

      return null;
    } catch (e) {
      debugPrint('Get my application error: $e');
      if (e.toString().contains('not found')) {
        return null;
      }
      rethrow;
    }
  }

  /// Get public guide info by ID (for verification)
  /// GET /api/guide/:id
  static Future<GuideApplication> getGuideById(int id) async {
    try {
      debugPrint('Getting guide by ID from: $_baseUrl/api/guide/$id');

      final response = await http.get(
        Uri.parse('$_baseUrl/api/guide/$id'),
        headers: {
          'Content-Type': 'application/json',
          'ngrok-skip-browser-warning': 'true',
        },
      ).timeout(const Duration(seconds: 30));

      debugPrint(
          'Get guide response: ${response.statusCode} - ${response.body}');

      if (response.statusCode == 404) {
        throw Exception('Guide not found');
      }

      if (response.body.isEmpty) {
        throw Exception('Empty response from server');
      }

      dynamic data;
      try {
        data = jsonDecode(response.body);
      } catch (e) {
        throw Exception('Invalid response from server');
      }

      if (response.statusCode == 200 && data['success'] == true) {
        return GuideApplication.fromJson(data['result']);
      }

      throw Exception(data['msg']?.toString() ?? 'Failed to fetch guide');
    } catch (e) {
      debugPrint('Get guide error: $e');
      rethrow;
    }
  }
}
