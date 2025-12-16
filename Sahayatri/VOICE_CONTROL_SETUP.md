# Voice Control Setup - Sahayatri

## Overview
Voice-first control for hands-free scenarios like driving. Uses speech-to-text for commands and text-to-speech for feedback.

## Packages Added
- `speech_to_text: ^7.0.0` - Speech recognition
- `flutter_tts: ^4.2.0` - Text-to-speech feedback

## Permissions Added

### Android (`android/app/src/main/AndroidManifest.xml`)
```xml
<uses-permission android:name="android.permission.RECORD_AUDIO" />
<uses-permission android:name="android.permission.BLUETOOTH" />
<uses-permission android:name="android.permission.BLUETOOTH_CONNECT" />
```

### iOS (`ios/Runner/Info.plist`)
```xml
<key>NSMicrophoneUsageDescription</key>
<string>Sahayatri needs microphone access for voice control features</string>
<key>NSSpeechRecognitionUsageDescription</key>
<string>Sahayatri uses speech recognition for hands-free voice commands</string>
```

## Files Created
- `lib/services/voice_service.dart` - STT/TTS management
- `lib/services/command_handler.dart` - Command pattern matching
- `lib/widgets/voice_control_fab.dart` - Mic button widget

## Available Voice Commands
| Command | Action |
|---------|--------|
| "go to home" / "home" | Navigate to Home tab |
| "open map" / "map" | Navigate to Map tab |
| "marketplace" / "shop" | Navigate to Marketplace |
| "bookmarks" / "saved" | Navigate to Bookmarks |
| "chat" | Navigate to Chat |
| "profile" | Open Profile page |
| "guides" | Open Guides list |
| "explore" | Open Explore page |
| "emergency" / "sos" | Open Emergency services |
| "back" | Go back / return to home |
| "help" / "commands" | List available commands |

## Usage
1. Tap the mic FAB (floating action button)
2. Speak your command
3. App will respond with voice feedback and execute action

## Adding Custom Commands
In any screen, register commands like this:
```dart
final cmd = Provider.of<CommandHandler>(context, listen: false);
final voice = Provider.of<VoiceService>(context, listen: false);

cmd.register(r'search for (.+)', (args) async {
  final query = args?['g1'] ?? '';
  await voice.speak("Searching for $query");
  // Execute search
}, description: "Search for something");
```

## Safety Note
⚠️ Using a phone while driving may be restricted by local law. Voice control is designed to minimize distractions but users should comply with local regulations.

## Run After Setup
```bash
flutter pub get
flutter run
```
