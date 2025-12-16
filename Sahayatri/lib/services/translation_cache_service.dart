// lib/services/translation_cache_service.dart
// Manages translation caching using Hive for offline-first translations

import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';

class TranslationCacheService {
  static final TranslationCacheService _instance = TranslationCacheService._internal();
  factory TranslationCacheService() => _instance;
  TranslationCacheService._internal();

  static const String _boxName = 'translationCacheBox';
  bool _isInitialized = false;

  /// Initialize the translation cache box
  static Future<void> init() async {
    if (!Hive.isBoxOpen(_boxName)) {
      await Hive.openBox<Map>(_boxName);
    }
    TranslationCacheService()._isInitialized = true;
    debugPrint('Translation cache initialized');
  }

  Box<Map>? get _box {
    if (!_isInitialized || !Hive.isBoxOpen(_boxName)) return null;
    return Hive.box<Map>(_boxName);
  }

  /// Get cached translation for a key in a specific locale
  String? getCached(String locale, String key) {
    final box = _box;
    if (box == null) return null;

    final localeMap = box.get(locale);
    if (localeMap == null) return null;

    return localeMap[key] as String?;
  }

  /// Save a single translation to cache
  Future<void> saveTranslation(String locale, String key, String translated) async {
    final box = _box;
    if (box == null) return;

    final Map<dynamic, dynamic> localeMap = Map.from(box.get(locale) ?? {});
    localeMap[key] = translated;
    await box.put(locale, localeMap);
  }

  /// Save multiple translations at once
  Future<void> saveTranslations(String locale, Map<String, String> translations) async {
    final box = _box;
    if (box == null) return;

    final Map<dynamic, dynamic> localeMap = Map.from(box.get(locale) ?? {});
    localeMap.addAll(translations);
    await box.put(locale, localeMap);
  }

  /// Get all cached translations for a locale
  Map<String, String> getAllCached(String locale) {
    final box = _box;
    if (box == null) return {};

    final localeMap = box.get(locale);
    if (localeMap == null) return {};

    return Map<String, String>.from(
      localeMap.map((k, v) => MapEntry(k.toString(), v.toString())),
    );
  }

  /// Check if a key is cached for a locale
  bool isCached(String locale, String key) {
    return getCached(locale, key) != null;
  }

  /// Get count of cached translations for a locale
  int getCacheCount(String locale) {
    final box = _box;
    if (box == null) return 0;

    final localeMap = box.get(locale);
    return localeMap?.length ?? 0;
  }

  /// Clear cache for a specific locale
  Future<void> clearLocale(String locale) async {
    final box = _box;
    if (box == null) return;
    await box.delete(locale);
  }

  /// Clear all translation cache
  Future<void> clearAll() async {
    final box = _box;
    if (box == null) return;
    await box.clear();
  }

  /// Get list of cached locales
  List<String> getCachedLocales() {
    final box = _box;
    if (box == null) return [];
    return box.keys.map((k) => k.toString()).toList();
  }
}
