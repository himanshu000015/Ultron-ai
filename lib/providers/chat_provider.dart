import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import '../models/message_model.dart';
import '../services/api_service.dart';

class ChatProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();
  final List<Message> _messages = [];
  bool _isLoading = false;
  String? _error;

  List<Message> get messages => _messages;
  bool get isLoading => _isLoading;
  String? get error => _error;

  ChatProvider() {
    _initializeChat();
  }

  void _initializeChat() {
    // Welcome message from Ultron
    _messages.add(
      Message(
        id: const Uuid().v4(),
        content:
            "Greetings. I am ULTRON. I am here to assist you with information, creative tasks, and intellectual discourse. What can I help you with?",
        isUser: false,
        timestamp: DateTime.now(),
        type: MessageType.text,
      ),
    );
    notifyListeners();
  }

  Future<void> sendMessage(String userMessage) async {
    if (userMessage.trim().isEmpty) return;

    // Add user message
    _messages.add(
      Message(
        id: const Uuid().v4(),
        content: userMessage,
        isUser: true,
        timestamp: DateTime.now(),
        type: MessageType.text,
      ),
    );

    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _apiService.getAIResponse(userMessage);

      _messages.add(
        Message(
          id: const Uuid().v4(),
          content: response,
          isUser: false,
          timestamp: DateTime.now(),
          type: MessageType.text,
        ),
      );

      _error = null;
    } catch (e) {
      _error = e.toString();
      _messages.add(
        Message(
          id: const Uuid().v4(),
          content: "Error processing request: ${e.toString()}",
          isUser: false,
          timestamp: DateTime.now(),
          type: MessageType.error,
        ),
      );
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearChat() {
    _messages.clear();
    _initializeChat();
    notifyListeners();
  }

  void deleteMessage(int index) {
    if (index >= 0 && index < _messages.length) {
      _messages.removeAt(index);
      notifyListeners();
    }
  }
}
