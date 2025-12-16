// lib/widgets/voice_control_fab.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sahayatri/services/voice_service.dart';
import 'package:sahayatri/services/command_handler.dart';

class VoiceControlFab extends StatefulWidget {
  final CommandHandler commandHandler;
  final VoidCallback? onUnrecognizedCommand;

  const VoiceControlFab({
    super.key,
    required this.commandHandler,
    this.onUnrecognizedCommand,
  });

  @override
  State<VoiceControlFab> createState() => _VoiceControlFabState();
}

class _VoiceControlFabState extends State<VoiceControlFab>
    with SingleTickerProviderStateMixin {
  late AnimationController _animController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  Future<void> _onSpeechResult(String text) async {
    final voice = Provider.of<VoiceService>(context, listen: false);
    final handled = await widget.commandHandler.handle(text);
    if (!handled) {
      await voice.speak("Sorry, I didn't understand. Try saying help for commands.");
      widget.onUnrecognizedCommand?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<VoiceService>(
      builder: (context, voice, child) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Listening indicator
            if (voice.isListening)
              Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.black87,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(
                      width: 12,
                      height: 12,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      voice.lastResult.isEmpty ? 'Listening...' : voice.lastResult,
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            // Mic FAB
            ScaleTransition(
              scale: voice.isListening ? _pulseAnimation : const AlwaysStoppedAnimation(1.0),
              child: FloatingActionButton(
                heroTag: 'voice_fab',
                onPressed: () async {
                  if (voice.isListening) {
                    await voice.stopListening();
                  } else {
                    voice.onResult = _onSpeechResult;
                    await voice.startListening();
                  }
                },
                backgroundColor: voice.isListening ? Colors.red : Colors.purple,
                child: Icon(
                  voice.isListening ? Icons.mic : Icons.mic_none,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
