// lib/services/command_handler.dart
import 'package:flutter/material.dart';

typedef CommandAction = Future<void> Function(Map<String, dynamic>? args);

class CommandHandler {
  final Map<RegExp, CommandAction> _commands = {};
  final Map<RegExp, String> _commandDescriptions = {};

  /// Register a voice command with a regex pattern
  void register(String pattern, CommandAction action, {String? description}) {
    final regex = RegExp(pattern, caseSensitive: false);
    _commands[regex] = action;
    if (description != null) {
      _commandDescriptions[regex] = description;
    }
  }

  /// Clear all registered commands
  void clear() {
    _commands.clear();
    _commandDescriptions.clear();
  }

  /// Handle spoken text and execute matching command
  Future<bool> handle(String spokenText) async {
    final text = spokenText.toLowerCase().trim();
    debugPrint('Voice command received: $text');

    for (final entry in _commands.entries) {
      final regex = entry.key;
      final match = regex.firstMatch(text);
      if (match != null) {
        final args = <String, dynamic>{};
        for (var i = 0; i <= match.groupCount; i++) {
          args['g$i'] = match.group(i);
        }
        debugPrint('Command matched: ${regex.pattern}');
        await entry.value(args);
        return true;
      }
    }
    return false;
  }

  /// Get list of available commands for help
  List<String> getAvailableCommands() {
    return _commandDescriptions.values.toList();
  }
}
