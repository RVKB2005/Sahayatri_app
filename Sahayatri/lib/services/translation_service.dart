// lib/services/translation_service.dart
// Handles API calls to translation services (Google Translate / Gemini)
// IMPORTANT: For production, proxy these calls through your backend!

import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

class TranslationService {
  static final TranslationService _instance = TranslationService._internal();
  factory TranslationService() => _instance;
  TranslationService._internal();

  String? get _geminiApiKey => dotenv.env['GEMINI_API_KEY'];
  String? get _backendUrl => dotenv.env['BACKEND_API_URL'];

  /// Translate text to target locale using Gemini API
  /// For production: Use backend proxy instead of direct API calls
  Future<String> translateText(String text, String targetLocale) async {
    if (text.trim().isEmpty) return text;

    // Try backend proxy first (recommended for production)
    try {
      final backendResult = await _translateViaBackend(text, targetLocale);
      if (backendResult != null) return backendResult;
    } catch (e) {
      debugPrint('Backend translation failed, falling back to Gemini: $e');
    }

    // Fallback to direct Gemini API (for dev/POC only)
    return await _translateViaGemini(text, targetLocale);
  }

  /// Batch translate multiple texts at once (more efficient)
  Future<Map<String, String>> translateBatch(
    List<String> texts,
    String targetLocale,
  ) async {
    if (texts.isEmpty) return {};

    final results = <String, String>{};
    
    // Try backend batch translation first
    try {
      final backendResults = await _translateBatchViaBackend(texts, targetLocale);
      if (backendResults != null) return backendResults;
    } catch (e) {
      debugPrint('Backend batch translation failed: $e');
    }

    // Fallback: translate one by one via Gemini
    for (final text in texts) {
      try {
        results[text] = await _translateViaGemini(text, targetLocale);
      } catch (e) {
        results[text] = text; // Keep original on failure
      }
    }
    return results;
  }

  /// Translate via your backend (RECOMMENDED for production)
  Future<String?> _translateViaBackend(String text, String targetLocale) async {
    if (_backendUrl == null || _backendUrl!.isEmpty) return null;

    try {
      final url = Uri.parse('$_backendUrl/api/translate');
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'ngrok-skip-browser-warning': 'true',
        },
        body: jsonEncode({
          'text': text,
          'target': targetLocale,
          'source': 'en',
        }),
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['translated'] as String?;
      }
    } catch (e) {
      debugPrint('Backend translation error: $e');
    }
    return null;
  }

  /// Batch translate via backend
  Future<Map<String, String>?> _translateBatchViaBackend(
    List<String> texts,
    String targetLocale,
  ) async {
    if (_backendUrl == null || _backendUrl!.isEmpty) return null;

    try {
      final url = Uri.parse('$_backendUrl/api/translate/batch');
      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'ngrok-skip-browser-warning': 'true',
        },
        body: jsonEncode({
          'texts': texts,
          'target': targetLocale,
          'source': 'en',
        }),
      ).timeout(const Duration(seconds: 30));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final translations = data['translations'] as Map<String, dynamic>?;
        if (translations != null) {
          return translations.map((k, v) => MapEntry(k, v.toString()));
        }
      }
    } catch (e) {
      debugPrint('Backend batch translation error: $e');
    }
    return null;
  }

  /// Direct Gemini API translation (DEV/POC only - don't ship API keys!)
  Future<String> _translateViaGemini(String text, String targetLocale) async {
    if (_geminiApiKey == null || _geminiApiKey!.isEmpty) {
      throw Exception('GEMINI_API_KEY not set in .env');
    }

    final languageName = _getLanguageName(targetLocale);
    final prompt = '''Translate the following English text to $languageName. 
Only return the translated text, nothing else. Preserve any placeholders like {name} or {count}.

Text: $text''';

    final url = Uri.parse(
      'https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-flash:generateContent?key=$_geminiApiKey',
    );

    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'contents': [
          {
            'parts': [
              {'text': prompt}
            ]
          }
        ],
        'generationConfig': {
          'temperature': 0.1,
          'maxOutputTokens': 500,
        },
      }),
    ).timeout(const Duration(seconds: 15));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final candidates = data['candidates'] as List?;
      if (candidates != null && candidates.isNotEmpty) {
        final content = candidates[0]['content'];
        final parts = content['parts'] as List?;
        if (parts != null && parts.isNotEmpty) {
          return (parts[0]['text'] as String).trim();
        }
      }
    }

    throw Exception('Gemini translation failed: ${response.statusCode}');
  }

  String _getLanguageName(String localeCode) {
    const languageNames = {
      // Jharkhand Regional Languages (Priority)
      'hi': 'Hindi',
      'khr': 'Khortha (a dialect of Hindi spoken in Jharkhand)',
      'sat': 'Santali',
      'ngp': 'Nagpuri (Sadri, a dialect spoken in Jharkhand)',
      'mun': 'Mundari (a Munda language spoken in Jharkhand)',
      // Other Indian Languages
      'bn': 'Bengali',
      'te': 'Telugu',
      'ta': 'Tamil',
      'mr': 'Marathi',
      'gu': 'Gujarati',
      'kn': 'Kannada',
      'ml': 'Malayalam',
      'pa': 'Punjabi',
      'or': 'Odia',
      'as': 'Assamese',
      'ur': 'Urdu',
      'sa': 'Sanskrit',
      'ne': 'Nepali',
      'sd': 'Sindhi',
      'ks': 'Kashmiri',
      'doi': 'Dogri',
      'kok': 'Konkani',
      'mai': 'Maithili',
      'mni': 'Manipuri',
      'bo': 'Bodo',
    };
    return languageNames[localeCode] ?? localeCode;
  }
}
