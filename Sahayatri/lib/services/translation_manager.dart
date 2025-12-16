// lib/services/translation_manager.dart
// Hybrid translation manager: combines slang static translations with
// dynamic API translations cached in Hive for offline use

import 'package:flutter/foundation.dart';
import 'translation_service.dart';
import 'translation_cache_service.dart';

class TranslationManager extends ChangeNotifier {
  static final TranslationManager _instance = TranslationManager._internal();
  factory TranslationManager() => _instance;
  TranslationManager._internal();

  final TranslationService _translationService = TranslationService();
  final TranslationCacheService _cacheService = TranslationCacheService();

  bool _isInitialized = false;
  final Set<String> _pendingTranslations = {};
  String _currentLocale = 'en';

  bool get isInitialized => _isInitialized;
  String get currentLocale => _currentLocale;

  /// Initialize the translation manager
  Future<void> init() async {
    if (_isInitialized) return;
    await TranslationCacheService.init();
    _isInitialized = true;
    debugPrint('TranslationManager initialized');
  }

  /// Set the current locale
  void setLocale(String locale) {
    if (_currentLocale != locale) {
      _currentLocale = locale;
      notifyListeners();
    }
  }

  /// Get translation for a key - returns cached or triggers fetch
  /// This is for dynamic content not in slang files
  String getTranslation(String key, String englishText, {String? locale}) {
    final targetLocale = locale ?? _currentLocale;
    
    // English doesn't need translation
    if (targetLocale == 'en') return englishText;

    // Check cache first
    final cached = _cacheService.getCached(targetLocale, key);
    if (cached != null) return cached;

    // Return English immediately, fetch translation in background
    _fetchAndCacheTranslation(key, englishText, targetLocale);
    return englishText;
  }

  /// Get translation with loading state callback
  Future<String> getTranslationAsync(
    String key,
    String englishText, {
    String? locale,
    Function(bool isLoading)? onLoadingChanged,
  }) async {
    final targetLocale = locale ?? _currentLocale;
    
    if (targetLocale == 'en') return englishText;

    // Check cache first
    final cached = _cacheService.getCached(targetLocale, key);
    if (cached != null) return cached;

    // Fetch translation
    onLoadingChanged?.call(true);
    try {
      final translated = await _translationService.translateText(
        englishText,
        targetLocale,
      );
      await _cacheService.saveTranslation(targetLocale, key, translated);
      onLoadingChanged?.call(false);
      notifyListeners();
      return translated;
    } catch (e) {
      debugPrint('Translation error for $key: $e');
      onLoadingChanged?.call(false);
      return englishText;
    }
  }

  /// Fetch and cache translation in background
  Future<void> _fetchAndCacheTranslation(
    String key,
    String englishText,
    String targetLocale,
  ) async {
    // Prevent duplicate requests
    final requestKey = '$targetLocale:$key';
    if (_pendingTranslations.contains(requestKey)) return;
    _pendingTranslations.add(requestKey);

    try {
      final translated = await _translationService.translateText(
        englishText,
        targetLocale,
      );
      await _cacheService.saveTranslation(targetLocale, key, translated);
      notifyListeners();
    } catch (e) {
      debugPrint('Background translation error for $key: $e');
      // Cache the English text as fallback
      await _cacheService.saveTranslation(targetLocale, key, englishText);
    } finally {
      _pendingTranslations.remove(requestKey);
    }
  }

  /// Pre-translate a list of key-value pairs for a locale
  Future<void> preTranslate(
    Map<String, String> keyValuePairs, {
    String? locale,
    Function(int completed, int total)? onProgress,
  }) async {
    final targetLocale = locale ?? _currentLocale;
    if (targetLocale == 'en') return;

    // Filter out already cached translations
    final toTranslate = <String, String>{};
    for (final entry in keyValuePairs.entries) {
      if (!_cacheService.isCached(targetLocale, entry.key)) {
        toTranslate[entry.key] = entry.value;
      }
    }

    if (toTranslate.isEmpty) {
      onProgress?.call(keyValuePairs.length, keyValuePairs.length);
      return;
    }

    int completed = keyValuePairs.length - toTranslate.length;
    onProgress?.call(completed, keyValuePairs.length);

    // Translate in batches
    final entries = toTranslate.entries.toList();
    const batchSize = 5;

    for (int i = 0; i < entries.length; i += batchSize) {
      final batch = entries.skip(i).take(batchSize).toList();
      final texts = batch.map((e) => e.value).toList();

      try {
        final translations = await _translationService.translateBatch(
          texts,
          targetLocale,
        );

        for (final entry in batch) {
          final translated = translations[entry.value] ?? entry.value;
          await _cacheService.saveTranslation(
            targetLocale,
            entry.key,
            translated,
          );
          completed++;
          onProgress?.call(completed, keyValuePairs.length);
        }
      } catch (e) {
        debugPrint('Batch translation error: $e');
        // Cache English as fallback
        for (final entry in batch) {
          await _cacheService.saveTranslation(
            targetLocale,
            entry.key,
            entry.value,
          );
          completed++;
          onProgress?.call(completed, keyValuePairs.length);
        }
      }
    }

    notifyListeners();
  }

  /// Translate dynamic content (like place names, descriptions)
  Future<String> translateDynamicContent(
    String content, {
    String? locale,
    String? cacheKey,
  }) async {
    final targetLocale = locale ?? _currentLocale;
    if (targetLocale == 'en') return content;

    // Use content hash as cache key if not provided
    final key = cacheKey ?? 'dynamic_${content.hashCode}';

    // Check cache
    final cached = _cacheService.getCached(targetLocale, key);
    if (cached != null) return cached;

    // Translate and cache
    try {
      final translated = await _translationService.translateText(
        content,
        targetLocale,
      );
      await _cacheService.saveTranslation(targetLocale, key, translated);
      return translated;
    } catch (e) {
      debugPrint('Dynamic content translation error: $e');
      return content;
    }
  }

  /// Get cache statistics
  Map<String, int> getCacheStats() {
    final stats = <String, int>{};
    for (final locale in _cacheService.getCachedLocales()) {
      stats[locale] = _cacheService.getCacheCount(locale);
    }
    return stats;
  }

  /// Clear cache for a locale
  Future<void> clearCache({String? locale}) async {
    if (locale != null) {
      await _cacheService.clearLocale(locale);
    } else {
      await _cacheService.clearAll();
    }
    notifyListeners();
  }
}
