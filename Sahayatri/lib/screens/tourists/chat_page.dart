import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:sahayatri/i18n/strings.g.dart';
import 'itinerary_view.dart';

class ChatPage extends StatefulWidget {
  final String? initialMessage;
  final Function(String)? onItineraryGenerated;

  const ChatPage({super.key, this.initialMessage, this.onItineraryGenerated});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  late final GenerativeModel _model;
  late final ChatSession _chat;
  final TextEditingController _textController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<ChatMessage> _messages = [];
  bool _isLoading = false;
  String? _apiKey;

  @override
  void initState() {
    super.initState();
    _loadApiKey();
    if (widget.initialMessage != null) {
      _textController.text = widget.initialMessage!;
    }
  }

  Future<void> _loadApiKey() async {
    _apiKey =
        dotenv.env['GEMINI_API_KEY'];
    _model = GenerativeModel(
      model: 'gemini-2.5-flash-lite',
      apiKey: _apiKey!,
      systemInstruction: Content.system(
        'You are a professional tourism assistant for Jharkhand, India. Make sure to keep responces very short with only necessary very information and no need of description with less number of activities. '
        'If the user asks to plan a trip or itinerary, you MUST return the response in strict JSON format ONLY, '
        'adhering to the following schema: '
        '[{"day": 1, "title": "Day Title", "activities": [{"time": "9:00 AM", "title": "Activity Title", "description": "Short description", "location": "Location Name", "duration": "1 hr"}]}] '
        'Do NOT wrap the JSON in markdown code blocks (like ```json). Return raw JSON. '
        'For other queries, respond in helpful plain text.',
      ),
    );
    _chat = _model.startChat();
  }

  Future<void> _sendMessage() async {
    final message = _textController.text.trim();
    if (message.isEmpty) return;

    setState(() {
      _messages.add(ChatMessage(text: message, isUser: true));
      _isLoading = true;
    });
    _textController.clear();
    _scrollToBottom();

    try {
      final response = await _chat.sendMessage(Content.text(message));
      final responseText = response.text ?? '';

      List<ItineraryDay>? itinerary;
      try {
        String jsonStr = responseText.trim();

        // 1. Try to find JSON block within markdown code blocks
        final codeBlockRegex = RegExp(r'```json\s*([\s\S]*?)\s*```');
        final match = codeBlockRegex.firstMatch(jsonStr);

        if (match != null) {
          jsonStr = match.group(1) ?? '';
        } else {
          // 2. If no code block, try to find the array brackets directly
          final startIndex = jsonStr.indexOf('[');
          final endIndex = jsonStr.lastIndexOf(']');

          if (startIndex != -1 && endIndex != -1 && endIndex > startIndex) {
            jsonStr = jsonStr.substring(startIndex, endIndex + 1);
          }
        }

        // 3. Attempt to parse
        if (jsonStr.startsWith('[') || jsonStr.startsWith('{')) {
          final List<dynamic> jsonList = jsonDecode(jsonStr);
          itinerary = jsonList.map((e) => ItineraryDay.fromJson(e)).toList();
        }
      } catch (e) {
        debugPrint('Not a JSON itinerary: $e');
      }

      setState(() {
        _messages.add(
          ChatMessage(text: responseText, isUser: false, itinerary: itinerary),
        );
        _isLoading = false;
      });
      _scrollToBottom();
    } catch (e) {
            debugPrint('Chat error: $e');
      setState(() {
        _messages.add(
          ChatMessage(
            text: "Sorry, I encountered an error. Please try again.",
            isUser: false,
          ),
        );
        _isLoading = false;
      });
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple[400],
        title: const Text(
          "Sahayatri ChatBot",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                return _buildMessageBubble(msg);
              },
            ),
          ),
          if (_isLoading)
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: CircularProgressIndicator(),
            ),
          _buildInputArea(),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(ChatMessage msg) {
    if (msg.itinerary != null) {
      return Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.purple.withOpacity(0.2)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.purple[50],
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                ),
              ),
              child: const Row(
                children: [
                  Icon(Icons.map, color: Colors.purple),
                  SizedBox(width: 8),
                  Text(
                    "Generated Itinerary",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.purple,
                    ),
                  ),
                ],
              ),
            ),
            ItineraryTimeline(
              days: msg.itinerary!,
              isScrollable: false,
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ItineraryViewScreen(
                        itineraryContent: msg.text,
                        initialDays: msg.itinerary,
                      ),
                    ),
                  );
                },
                icon: const Icon(Icons.fullscreen),
                label: Text(context.t.chat.view_fullscreen),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 45),
                ),
              ),
            ),
          ],
        ),
      );
    }

    return Align(
      alignment: msg.isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.all(12),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.8,
        ),
        decoration: BoxDecoration(
          color: msg.isUser ? Colors.purple[100] : Colors.grey[200],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(msg.text, style: const TextStyle(color: Colors.black87)),
      ),
    );
  }

  Widget _buildInputArea() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            offset: const Offset(0, -2),
            blurRadius: 5,
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _textController,
              decoration: InputDecoration(
                hintText: "Ask about Jharkhand tourism...",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey[100],
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
              ),
              onSubmitted: (_) => _sendMessage(),
            ),
          ),
          const SizedBox(width: 8),
          FloatingActionButton(
            onPressed: _sendMessage,
            backgroundColor: Colors.purple,
            mini: true,
            child: const Icon(Icons.send, color: Colors.white),
          ),
        ],
      ),
    );
  }
}

class ChatMessage {
  final String text;
  final bool isUser;
  final List<ItineraryDay>? itinerary;

  ChatMessage({required this.text, required this.isUser, this.itinerary});
}
