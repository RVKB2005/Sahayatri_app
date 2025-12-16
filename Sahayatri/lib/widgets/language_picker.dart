// lib/widgets/language_picker.dart
// Language picker widget with support for dynamic translation

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../i18n/strings.g.dart';
import '../services/translation_manager.dart';

/// Supported languages with their display names
class SupportedLanguage {
  final String code;
  final String name;
  final String nativeName;
  final AppLocale? slangLocale;

  const SupportedLanguage({
    required this.code,
    required this.name,
    required this.nativeName,
    this.slangLocale,
  });
}

/// List of all supported languages
/// Jharkhand regional languages are prioritized at the top
/// After running `dart run slang`, all Jharkhand languages will have static support
const List<SupportedLanguage> supportedLanguages = [
  // === Primary Languages (Static) ===
  SupportedLanguage(
    code: 'en',
    name: 'English',
    nativeName: 'English',
    slangLocale: AppLocale.en,
  ),
  SupportedLanguage(
    code: 'hi',
    name: 'Hindi',
    nativeName: 'हिन्दी',
    slangLocale: AppLocale.hi,
  ),

  // === Jharkhand Regional Languages (Static) ===
  SupportedLanguage(
    code: 'khr',
    name: 'Khortha',
    nativeName: 'खोरठा',
    slangLocale: AppLocale.khr,
  ),
  SupportedLanguage(
    code: 'sat',
    name: 'Santali',
    nativeName: 'संताली',
    slangLocale: AppLocale.sat,
  ),
  SupportedLanguage(
    code: 'ngp',
    name: 'Nagpuri',
    nativeName: 'नागपुरी',
    slangLocale: AppLocale.ngp,
  ),
  SupportedLanguage(
    code: 'mun',
    name: 'Mundari',
    nativeName: 'मुंडारी',
    slangLocale: AppLocale.mun,
  ),

  // === Other Indian Languages (Dynamic Translation) ===
  SupportedLanguage(code: 'bn', name: 'Bengali', nativeName: 'বাংলা'),
  SupportedLanguage(code: 'or', name: 'Odia', nativeName: 'ଓଡ଼ିଆ'),
  SupportedLanguage(code: 'mr', name: 'Marathi', nativeName: 'मराठी'),
  SupportedLanguage(code: 'te', name: 'Telugu', nativeName: 'తెలుగు'),
  SupportedLanguage(code: 'ta', name: 'Tamil', nativeName: 'தமிழ்'),
  SupportedLanguage(code: 'gu', name: 'Gujarati', nativeName: 'ગુજરાતી'),
  SupportedLanguage(code: 'kn', name: 'Kannada', nativeName: 'ಕನ್ನಡ'),
  SupportedLanguage(code: 'ml', name: 'Malayalam', nativeName: 'മലയാളം'),
  SupportedLanguage(code: 'pa', name: 'Punjabi', nativeName: 'ਪੰਜਾਬੀ'),
  SupportedLanguage(code: 'as', name: 'Assamese', nativeName: 'অসমীয়া'),
  SupportedLanguage(code: 'ur', name: 'Urdu', nativeName: 'اردو'),
];

/// Language picker dialog
class LanguagePicker extends StatelessWidget {
  final bool showAllLanguages;

  const LanguagePicker({
    super.key,
    this.showAllLanguages = true,
  });

  @override
  Widget build(BuildContext context) {
    final translationManager = context.watch<TranslationManager>();
    final currentLocale = translationManager.currentLocale;

    final languages = showAllLanguages
        ? supportedLanguages
        : supportedLanguages.where((l) => l.slangLocale != null).toList();

    // Jharkhand regional language codes
    const jharkhandCodes = {'khr', 'sat', 'ngp', 'mun'};

    return AlertDialog(
      title: Text(context.t.dialogs.select_language),
      content: SizedBox(
        width: double.maxFinite,
        child: ListView.builder(
          shrinkWrap: true,
          itemCount: languages.length,
          itemBuilder: (context, index) {
            final lang = languages[index];
            final isSelected = lang.code == currentLocale;
            final hasSlangSupport = lang.slangLocale != null;
            final isJharkhandLang = jharkhandCodes.contains(lang.code);

            // Add section header before first Jharkhand language
            Widget? header;
            if (index == 2 && showAllLanguages) {
              header = Padding(
                padding: const EdgeInsets.only(top: 8, bottom: 4, left: 16),
                child: Text(
                  '— Jharkhand Languages —',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.purple.shade700,
                  ),
                ),
              );
            } else if (index == 6 && showAllLanguages) {
              header = Padding(
                padding: const EdgeInsets.only(top: 8, bottom: 4, left: 16),
                child: Text(
                  '— Other Languages —',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey.shade600,
                  ),
                ),
              );
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (header != null) header,
                ListTile(
                  leading: isSelected
                      ? Icon(Icons.check_circle,
                          color: Theme.of(context).primaryColor)
                      : const Icon(Icons.circle_outlined),
                  title: Text(lang.nativeName),
                  subtitle: Text(
                    lang.name +
                        (hasSlangSupport
                            ? ''
                            : isJharkhandLang
                                ? ' (Jharkhand)'
                                : ' (Dynamic)'),
                    style: TextStyle(
                      fontSize: 12,
                      color: isJharkhandLang
                          ? Colors.purple
                          : hasSlangSupport
                              ? null
                              : Colors.orange,
                    ),
                  ),
                  selected: isSelected,
                  onTap: () => _selectLanguage(context, lang),
                ),
              ],
            );
          },
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(context.t.common.cancel),
        ),
      ],
    );
  }

  void _selectLanguage(BuildContext context, SupportedLanguage lang) {
    final translationManager = context.read<TranslationManager>();

    // Update slang locale if supported, otherwise default to English for UI
    if (lang.slangLocale != null) {
      LocaleSettings.setLocale(lang.slangLocale!);
    } else {
      // For dynamic-only languages, keep slang on English but use dynamic translation
      LocaleSettings.setLocale(AppLocale.en);
    }

    // Update translation manager locale for dynamic translations
    translationManager.setLocale(lang.code);

    Navigator.pop(context);

    // Show info for dynamic-only languages
    if (lang.slangLocale == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '${lang.name} uses dynamic translation. '
            'First-time translations may take a moment.',
          ),
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  /// Show the language picker dialog
  static Future<void> show(BuildContext context, {bool showAllLanguages = true}) {
    return showDialog(
      context: context,
      builder: (context) => LanguagePicker(showAllLanguages: showAllLanguages),
    );
  }
}

/// Compact language selector button
class LanguageButton extends StatelessWidget {
  final bool showAllLanguages;

  const LanguageButton({
    super.key,
    this.showAllLanguages = true,
  });

  @override
  Widget build(BuildContext context) {
    final translationManager = context.watch<TranslationManager>();
    final currentLang = supportedLanguages.firstWhere(
      (l) => l.code == translationManager.currentLocale,
      orElse: () => supportedLanguages.first,
    );

    return TextButton.icon(
      onPressed: () => LanguagePicker.show(context, showAllLanguages: showAllLanguages),
      icon: const Icon(Icons.language, size: 20),
      label: Text(currentLang.nativeName),
    );
  }
}

/// Icon-only language button for app bars
class LanguageIconButton extends StatelessWidget {
  final bool showAllLanguages;

  const LanguageIconButton({
    super.key,
    this.showAllLanguages = true,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.language),
      tooltip: 'Change Language',
      onPressed: () => LanguagePicker.show(context, showAllLanguages: showAllLanguages),
    );
  }
}
