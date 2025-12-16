// lib/services/voice_service.dart
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:flutter_tts/flutter_tts.dart';

typedef OnTextCallback = void Function(String text);

class VoiceService with ChangeNotifier {
  final stt.SpeechToText _stt = stt.SpeechToText();
  final FlutterTts _tts = FlutterTts();

  bool _available = false;
  bool get isAvailable => _available;

  bool _listening = false;
  bool get isListening => _listening;

  String lastResult = '';
  OnTextCallback? onResult;

  // Driving mode - limits distractions
  bool _drivingMode = false;
  bool get drivingMode => _drivingMode;
  set drivingMode(bool value) {
    _drivingMode = value;
    notifyListeners();
  }

  VoiceService() {
    _initTts();
  }

  Future<void> init() async {
    _available = await _stt.initialize(
      onStatus: _onStatus,
      onError: _onError,
    );
    notifyListeners();
  }

  void _initTts() {
    _tts.setIosAudioCategory(
      IosTextToSpeechAudioCategory.playback,
      [
        IosTextToSpeechAudioCategoryOptions.mixWithOthers,
      ],
    );
    _tts.setSpeechRate(0.45);
    _tts.setPitch(1.0);
    _tts.setLanguage('en-US');
  }

  Future<void> speak(String text) async {
    await _tts.stop();
    await _tts.speak(text);
  }

  Future<void> startListening({bool partialResults = true}) async {
    if (!_available) {
      await init();
      if (!_available) {
        speak("Microphone not available");
        return;
      }
    }

    _listening = true;
    lastResult = '';
    notifyListeners();

    await _stt.listen(
      onResult: (result) {
        lastResult = result.recognizedWords;
        onResult?.call(lastResult);
        if (result.finalResult) {
          stopListening();
        }
      },
      listenMode: stt.ListenMode.dictation,
      partialResults: partialResults,
    );
  }

  Future<void> stopListening() async {
    if (!_listening) return;
    await _stt.stop();
    _listening = false;
    notifyListeners();
  }

  void _onStatus(String status) {
    if (status == 'done' || status == 'notListening') {
      _listening = false;
      notifyListeners();
    }
  }

  void _onError(dynamic error) {
    debugPrint('Voice error: $error');
    _listening = false;
    notifyListeners();
  }

  @override
  void dispose() {
    _stt.stop();
    _tts.stop();
    super.dispose();
  }
}
