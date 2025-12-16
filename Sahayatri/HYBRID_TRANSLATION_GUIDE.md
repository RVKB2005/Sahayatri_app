# Hybrid Translation System Guide

This app uses a hybrid translation approach:
1. **Static translations** via slang (English + Hindi pre-defined)
2. **Dynamic translations** via API (Gemini/backend) with Hive caching

## Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                        UI Layer                              │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────────┐   │
│  │ slang t.xxx  │  │TranslatedText│  │TranslatedRichText│   │
│  │ (static)     │  │ (dynamic)    │  │ (long content)   │   │
│  └──────────────┘  └──────────────┘  └──────────────────┘   │
└─────────────────────────────────────────────────────────────┘
                              │
                              ▼
┌─────────────────────────────────────────────────────────────┐
│                   TranslationManager                         │
│  - Coordinates between slang and dynamic translations        │
│  - Manages locale state                                      │
│  - Handles pre-translation batching                          │
└─────────────────────────────────────────────────────────────┘
                              │
              ┌───────────────┴───────────────┐
              ▼                               ▼
┌──────────────────────┐        ┌──────────────────────┐
│TranslationCacheService│        │  TranslationService  │
│  (Hive persistence)   │        │  (API calls)         │
│  - Offline-first      │        │  - Backend proxy     │
│  - Per-locale storage │        │  - Gemini fallback   │
└──────────────────────┘        └──────────────────────┘
```

## Usage

### 1. Static Translations (slang)
For UI strings defined in `lib/i18n/strings_*.i18n.yaml`:

```dart
import 'package:sahayatri/i18n/strings.g.dart';

// Method A: Direct access
Text(t.home.welcome)

// Method B: With context (rebuilds on locale change)
final t = Translations.of(context);
Text(t.login.title)
```

### 2. Dynamic Translations (API content)
For content from APIs, databases, or user-generated content:

```dart
import 'package:sahayatri/widgets/translated_text.dart';
import 'package:sahayatri/widgets/translated_rich_text.dart';

// Short text (titles, names)
TranslatedText(
  translationKey: 'dest_name_${destination.id}',
  englishText: destination.name,
  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
)

// Long content (descriptions)
TranslatedRichText(
  cacheKey: 'dest_desc_${destination.id}',
  englishContent: destination.description,
  style: TextStyle(fontSize: 14),
  maxLines: 5,
)
```

### 3. Programmatic Translation

```dart
import 'package:sahayatri/services/translation_manager.dart';

final manager = context.read<TranslationManager>();

// Synchronous (returns cached or English fallback)
String text = manager.getTranslation('key', 'English text');

// Asynchronous (waits for translation)
String text = await manager.getTranslationAsync('key', 'English text');

// Translate dynamic content
String translated = await manager.translateDynamicContent(
  'Some English content',
  cacheKey: 'unique_key',
);
```

### 4. Pre-translate Content

```dart
// Pre-translate a batch of content
await manager.preTranslate(
  {
    'dest_name_1': 'Dassam Falls',
    'dest_desc_1': 'Beautiful waterfall in Ranchi...',
    'dest_name_2': 'Betla National Park',
  },
  onProgress: (completed, total) {
    print('Progress: $completed/$total');
  },
);
```

### 5. Language Picker

```dart
import 'package:sahayatri/widgets/language_picker.dart';

// In AppBar
actions: [
  LanguageIconButton(showAllLanguages: true),
]

// Or show dialog
LanguagePicker.show(context);

// Or use button
LanguageButton()
```

## Supported Languages

### Primary Languages (Static - slang)
| Code | Language   | Native Name |
|------|------------|-------------|
| en   | English    | English     |
| hi   | Hindi      | हिन्दी       |

### Jharkhand Regional Languages (Static - slang)
| Code | Language   | Native Name |
|------|------------|-------------|
| khr  | Khortha    | खोरठा       |
| sat  | Santali    | संताली       |
| ngp  | Nagpuri    | नागपुरी     |
| mun  | Mundari    | मुंडारी      |

### Other Indian Languages (Dynamic - API translation)
| Code | Language   | Native Name |
|------|------------|-------------|
| bn   | Bengali    | বাংলা       |
| or   | Odia       | ଓଡ଼ିଆ       |
| mr   | Marathi    | मराठी       |
| te   | Telugu     | తెలుగు      |
| ta   | Tamil      | தமிழ்       |
| gu   | Gujarati   | ગુજરાતી     |
| kn   | Kannada    | ಕನ್ನಡ       |
| ml   | Malayalam  | മലയാളം      |
| pa   | Punjabi    | ਪੰਜਾਬੀ      |
| as   | Assamese   | অসমীয়া     |
| ur   | Urdu       | اردو        |

## How Caching Works

1. User switches to Hindi
2. App checks Hive cache for `hi:dest_name_1`
3. If cached → return immediately (offline works!)
4. If not cached → show English, fetch translation in background
5. Save to Hive → next time it's instant

## Production Security

**DO NOT ship API keys in the app!**

For production, implement a backend proxy:

```go
// Backend endpoint: POST /api/translate
func translateHandler(w http.ResponseWriter, r *http.Request) {
    var req struct {
        Text   string `json:"text"`
        Target string `json:"target"`
    }
    json.NewDecoder(r.Body).Decode(&req)
    
    // Call Google Translate with YOUR secret key
    translated := callGoogleTranslate(req.Text, req.Target, os.Getenv("GOOGLE_TRANSLATE_KEY"))
    
    json.NewEncoder(w).Encode(map[string]string{
        "translated": translated,
    })
}
```

The app's `TranslationService` will automatically try the backend first.

## Files Created

```
lib/
├── services/
│   ├── translation_cache_service.dart  # Hive caching
│   ├── translation_service.dart        # API calls
│   └── translation_manager.dart        # Coordination
├── widgets/
│   ├── translated_text.dart            # Short text widget
│   ├── translated_rich_text.dart       # Long content widget
│   └── language_picker.dart            # Language selection
└── utils/
    └── translation_helpers.dart        # Helper utilities
```

## Example: Translating Destination Details

```dart
class DestinationDetailPage extends StatelessWidget {
  final Destination destination;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Name - uses dynamic translation
        TranslatedText(
          translationKey: TranslationKeys.destinationName(destination.id),
          englishText: destination.name,
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        
        // Location - uses dynamic translation
        TranslatedText(
          translationKey: TranslationKeys.destinationLocation(destination.id),
          englishText: destination.location,
          style: TextStyle(color: Colors.grey),
        ),
        
        // Description - uses rich text for longer content
        TranslatedRichText(
          cacheKey: TranslationKeys.destinationDesc(destination.id),
          englishContent: destination.description,
          style: TextStyle(fontSize: 14),
        ),
        
        // Static UI text - uses slang
        Text(t.explore.recommended),
      ],
    );
  }
}
```
