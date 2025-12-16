// lib/widgets/translated_text.dart
// Widget for displaying dynamically translated text with loading state

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/translation_manager.dart';

/// A widget that displays translated text with automatic caching
/// Use this for dynamic content not covered by slang static translations
class TranslatedText extends StatefulWidget {
  /// Unique key for caching this translation
  final String translationKey;
  
  /// The English source text to translate
  final String englishText;
  
  /// Text style
  final TextStyle? style;
  
  /// Text alignment
  final TextAlign? textAlign;
  
  /// Maximum lines
  final int? maxLines;
  
  /// Overflow behavior
  final TextOverflow? overflow;
  
  /// Whether to show loading indicator
  final bool showLoadingIndicator;

  const TranslatedText({
    super.key,
    required this.translationKey,
    required this.englishText,
    this.style,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.showLoadingIndicator = false,
  });

  @override
  State<TranslatedText> createState() => _TranslatedTextState();
}

class _TranslatedTextState extends State<TranslatedText> {
  String _displayedText = '';
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadTranslation();
  }

  @override
  void didUpdateWidget(TranslatedText oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.englishText != widget.englishText ||
        oldWidget.translationKey != widget.translationKey) {
      _loadTranslation();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Reload when locale changes
    _loadTranslation();
  }

  Future<void> _loadTranslation() async {
    final manager = context.read<TranslationManager>();
    
    // Get immediate result (cached or English fallback)
    final immediate = manager.getTranslation(
      widget.translationKey,
      widget.englishText,
    );
    
    if (mounted) {
      setState(() {
        _displayedText = immediate;
      });
    }

    // If not cached, fetch async and update
    if (immediate == widget.englishText && manager.currentLocale != 'en') {
      if (mounted) setState(() => _isLoading = true);
      
      final translated = await manager.getTranslationAsync(
        widget.translationKey,
        widget.englishText,
      );
      
      if (mounted) {
        setState(() {
          _displayedText = translated;
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // Listen to TranslationManager for updates
    context.watch<TranslationManager>();

    if (widget.showLoadingIndicator && _isLoading) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: Text(
              _displayedText.isEmpty ? widget.englishText : _displayedText,
              style: widget.style,
              textAlign: widget.textAlign,
              maxLines: widget.maxLines,
              overflow: widget.overflow,
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 12,
            height: 12,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: widget.style?.color ?? Theme.of(context).primaryColor,
            ),
          ),
        ],
      );
    }

    return Text(
      _displayedText.isEmpty ? widget.englishText : _displayedText,
      style: widget.style,
      textAlign: widget.textAlign,
      maxLines: widget.maxLines,
      overflow: widget.overflow,
    );
  }
}

/// Extension for easy translation of strings
extension TranslationExtension on String {
  /// Translate this string using TranslationManager
  /// Usage: 'Hello'.tr(context, key: 'greeting')
  String tr(BuildContext context, {required String key}) {
    final manager = context.read<TranslationManager>();
    return manager.getTranslation(key, this);
  }
}
