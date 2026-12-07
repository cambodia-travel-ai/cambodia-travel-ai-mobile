import 'package:flutter/material.dart';
import 'package:cambodia_travel_ai_mobile/features/ai_chat/models/chat_models.dart';
import 'package:cambodia_travel_ai_mobile/features/ai_chat/services/ai_chat_api_service.dart';

class AiChatProvider extends ChangeNotifier {
  List<ChatMessage> _messages = [];
  List<ChatSession> _chatSessions = [];
  ChatSession? _currentSession;
  bool _isLoading = false;
  bool _isSending = false;
  String? _error;

  List<ChatMessage> get messages => _messages;
  List<ChatSession> get chatSessions => _chatSessions;
  ChatSession? get currentSession => _currentSession;
  bool get isLoading => _isLoading;
  bool get isSending => _isSending;
  String? get error => _error;

  AiChatProvider() {
    _loadChatHistory();
  }

  Future<void> _loadChatHistory() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _chatSessions = await AiChatApiService.getChatHistory();
      if (_chatSessions.isNotEmpty) {
        _currentSession = _chatSessions.first;
        _messages = _currentSession!.messages;
      }
    } catch (e) {
      _error = 'Failed to load chat history: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> sendMessage(String content) async {
    if (content.trim().isEmpty || _isSending) return;

    _isSending = true;
    _error = null;

    // Add user message immediately
    final userMessage = ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      content: content.trim(),
      isUser: true,
      timestamp: DateTime.now(),
    );
    _messages.add(userMessage);
    notifyListeners();

    // Show typing indicator
    final typingMessage = ChatMessage(
      id: 'typing_${DateTime.now().millisecondsSinceEpoch}',
      content: '',
      isUser: false,
      timestamp: DateTime.now(),
      isLoading: true,
    );
    _messages.add(typingMessage);
    notifyListeners();

    try {
      // Send to API
      final response = await AiChatApiService.sendMessage(
        content,
        sessionId: _currentSession?.id,
      );

      // Remove typing indicator
      _messages.removeWhere((m) => m.id == typingMessage.id);

      // Add AI response
      _messages.add(response);
      
      // Update current session
      if (_currentSession != null) {
        _currentSession = _currentSession!.copyWith(
          messages: _messages,
          updatedAt: DateTime.now(),
        );
      }
      
      _error = null;
    } catch (e) {
      // Remove typing indicator
      _messages.removeWhere((m) => m.id == typingMessage.id);
      
      // Add error message
      _messages.add(ChatMessage(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        content: 'Sorry, I encountered an error. Please try again.',
        isUser: false,
        timestamp: DateTime.now(),
      ));
      _error = 'Failed to send message: $e';
    } finally {
      _isSending = false;
      notifyListeners();
    }
  }

  Future<void> createNewChat() async {
    try {
      final session = await AiChatApiService.createChatSession();
      _chatSessions.insert(0, session);
      _currentSession = session;
      _messages = [];
      notifyListeners();
    } catch (e) {
      _error = 'Failed to create new chat: $e';
      notifyListeners();
    }
  }

  Future<void> selectSession(ChatSession session) async {
    _currentSession = session;
    _messages = session.messages;
    notifyListeners();
  }

  Future<void> deleteSession(String sessionId) async {
    try {
      await AiChatApiService.deleteChatSession(sessionId);
      _chatSessions.removeWhere((s) => s.id == sessionId);
      if (_currentSession?.id == sessionId) {
        _currentSession = _chatSessions.isNotEmpty ? _chatSessions.first : null;
        _messages = _currentSession?.messages ?? [];
      }
      notifyListeners();
    } catch (e) {
      _error = 'Failed to delete chat: $e';
      notifyListeners();
    }
  }

  Future<void> clearHistory() async {
    if (_currentSession != null) {
      await deleteSession(_currentSession!.id);
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}