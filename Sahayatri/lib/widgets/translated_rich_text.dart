// lib/widgets/translated_rich_text.dart
// Widget for translating longer content like descriptions

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/translation_manager.dart';

/// Widget for translating longer dynamic content (descriptions, etc.)
class TranslatedRichText extends StatefulWidget {
  /// Unique cache key for this content
  final String cacheKey;
  
  /// The English source content
  final String englishContent;
  
  /// Text style
  final TextStyle? style;
  
  /// Text alignment
  final TextAlign? textAlign;
  
  /// Maximum lines (null for unlimited)
  final int? maxLines;
  
  /// Overflow behavior
  final TextOverflow? overflow;
  
  /// Placeholder widget while loading
  final Widget? loadingPlaceholder;

  const TranslatedRichText({
    super.key,
    required this.cacheKey,
    required this.englishContent,
    this.style,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.loadingPlaceholder,
  });

  @override
  State<TranslatedRichText> createState() => _TranslatedRichTextState();
}

class _TranslatedRichTextState extends State<TranslatedRichText> {
  String _content = '';
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _content = widget.englishContent;
    _loadTranslation();
  }

  @override
  void didUpdateWidget(TranslatedRichText oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.englishContent != widget.englishContent ||
        oldWidget.cacheKey != widget.cacheKey) {
      _content = widget.englishContent;
      _loadTranslation();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _loadTranslation();
  }

  Future<void> _loadTranslation() async {
    final manager = context.read<TranslationManager>();
    
    if (manager.currentLocale == 'en') {
      if (mounted) {
        setState(() {
          _content = widget.englishContent;
          _isLoading = false;
        });
      }
      return;
    }

    if (mounted) setState(() => _isLoading = true);

    try {
      final translated = await manager.translateDynamicContent(
        widget.englishContent,
        cacheKey: widget.cacheKey,
      );
      
      if (mounted) {
        setState(() {
          _content = translated;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _content = widget.englishContent;
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    context.watch<TranslationManager>();

    if (_isLoading && widget.loadingPlaceholder != null) {
      return widget.loadingPlaceholder!;
    }

    if (_isLoading) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            _content,
            style: widget.style,
            textAlign: widget.textAlign,
            maxLines: widget.maxLines,
            overflow: widget.overflow,
          ),
          const SizedBox(height: 4),
          SizedBox(
            width: 16,
            height: 16,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: Theme.of(context).primaryColor.withOpacity(0.5),
            ),
          ),
        ],
      );
    }

    return Text(
      _content,
      style: widget.style,
      textAlign: widget.textAlign,
      maxLines: widget.maxLines,
      overflow: widget.overflow,
    );
  }
}
