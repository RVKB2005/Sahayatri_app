import 'package:hive_flutter/hive_flutter.dart';

class ApiCacheService {
  static final ApiCacheService _instance = ApiCacheService._internal();
  factory ApiCacheService() => _instance;
  ApiCacheService._internal();

  static const String _boxName = 'apiCacheBox';

  Box<String> get _box => Hive.box<String>(_boxName);

  /// Initialize Hive and open the cache box
  static Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox<String>(_boxName);
  }

  /// Save plain text/JSON response for a given cache key
  Future<void> saveResponse(String key, String data) async {
    await _box.put(key, data);
  }

  /// Get cached response for a given key, or null if not present
  String? getResponse(String key) {
    return _box.get(key);
  }

  /// Clear all cached data
  Future<void> clearAll() async {
    await _box.clear();
  }

  /// Delete a specific cache entry
  Future<void> deleteResponse(String key) async {
    await _box.delete(key);
  }
}
