// lib/utils/translation_helpers.dart
// Helper utilities for translation throughout the app

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/translation_manager.dart';

/// Extension on BuildContext for easy translation access
extension TranslationContext on BuildContext {
  /// Get the TranslationManager instance
  TranslationManager get translationManager => read<TranslationManager>();
  
  /// Get current locale code
  String get currentLocale => watch<TranslationManager>().currentLocale;
  
  /// Translate dynamic content with caching
  /// Use for content not in slang files (e.g., API data, user content)
  Future<String> translateDynamic(String englishText, {String? cacheKey}) {
    return read<TranslationManager>().translateDynamicContent(
      englishText,
      cacheKey: cacheKey,
    );
  }
  
  /// Get translation synchronously (returns cached or English fallback)
  String tr(String key, String englishText) {
    return read<TranslationManager>().getTranslation(key, englishText);
  }
}

/// Pre-defined translation keys for common dynamic content
class TranslationKeys {
  // Destination content
  static String destinationName(int id) => 'dest_name_$id';
  static String destinationDesc(int id) => 'dest_desc_$id';
  static String destinationLocation(int id) => 'dest_loc_$id';
  
  // Guide content
  static String guideName(int id) => 'guide_name_$id';
  static String guideBio(int id) => 'guide_bio_$id';
  
  // Review content
  static String reviewText(int id) => 'review_$id';
  
  // Event content
  static String eventName(String id) => 'event_name_$id';
  static String eventDesc(String id) => 'event_desc_$id';
  
  // Category names
  static String category(String name) => 'cat_${name.toLowerCase().replaceAll(' ', '_')}';
}

/// Widget that shows translation progress
class TranslationProgressIndicator extends StatelessWidget {
  final int completed;
  final int total;
  final String? label;

  const TranslationProgressIndicator({
    super.key,
    required this.completed,
    required this.total,
    this.label,
  });

  @override
  Widget build(BuildContext context) {
    final progress = total > 0 ? completed / total : 0.0;
    
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (label != null) ...[
          Text(
            label!,
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
          const SizedBox(height: 4),
        ],
        LinearProgressIndicator(
          value: progress,
          backgroundColor: Colors.grey[200],
          valueColor: AlwaysStoppedAnimation<Color>(
            Theme.of(context).primaryColor,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          '$completed / $total',
          style: const TextStyle(fontSize: 10, color: Colors.grey),
        ),
      ],
    );
  }
}

/// Mixin for screens that need to pre-translate content
mixin TranslationPreloader<T extends StatefulWidget> on State<T> {
  bool _isPreloading = false;
  int _preloadCompleted = 0;
  int _preloadTotal = 0;

  bool get isPreloadingTranslations => _isPreloading;
  int get preloadCompleted => _preloadCompleted;
  int get preloadTotal => _preloadTotal;

  /// Override this to provide content to pre-translate
  Map<String, String> getContentToPreload() => {};

  /// Call this to start pre-loading translations
  Future<void> preloadTranslations() async {
    final content = getContentToPreload();
    if (content.isEmpty) return;

    final manager = context.read<TranslationManager>();
    if (manager.currentLocale == 'en') return;

    setState(() {
      _isPreloading = true;
      _preloadTotal = content.length;
      _preloadCompleted = 0;
    });

    await manager.preTranslate(
      content,
      onProgress: (completed, total) {
        if (mounted) {
          setState(() {
            _preloadCompleted = completed;
            _preloadTotal = total;
          });
        }
      },
    );

    if (mounted) {
      setState(() => _isPreloading = false);
    }
  }
}
