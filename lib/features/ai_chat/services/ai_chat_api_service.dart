import 'package:cambodia_travel_ai_mobile/features/ai_chat/models/chat_models.dart';

class AiChatApiService {
  // Mock responses for development
  static const List<String> _mockResponses = [
    'Hello! I\'m your Cambodia Travel AI assistant. How can I help you plan your trip to the Kingdom of Wonder?',
    'Angkor Wat is a must-visit! The best time to visit is during sunrise (around 5:30 AM) or late afternoon. Would you like me to help you plan a visit?',
    'For a 3-day trip to Siem Reap, I recommend: Day 1 - Angkor Wat sunrise, Angkor Thom, Ta Prohm. Day 2 - Banteay Srei, floating village. Day 3 - Local markets, cooking class.',
    'Cambodian cuisine is delicious! Try Amok (fish curry), Lok Lak (stir-fried beef), and Nom Banh Chok (rice noodles). Any dietary preferences?',
    'The best time to visit Cambodia is November to March (dry season). April-May is very hot, June-October is rainy season but fewer crowds.',
    'For transportation, tuk-tuks are great for short distances. For longer trips, consider private drivers or domestic flights between Phnom Penh and Siem Reap.',
    'Don\'t miss the Killing Fields and Tuol Sleng Genocide Museum in Phnom Penh for important historical context.',
    'Kampot and Kep are lovely coastal towns - great for pepper plantations, caves, and fresh seafood!',
  ];

  static int _mockIndex = 0;

  /// Send a message to the AI chat API
  static Future<ChatMessage> sendMessage(String message, {String? sessionId}) async {
    // TODO: Replace with real API call when backend is ready
    // final response = await ApiClient.post(
    //   ApiConstants.aiChatEndpoint,
    //   data: {
    //     'message': message,
    //     'session_id': sessionId,
    //   },
    // );
    // return ChatMessage.fromJson(response);

    // Mock implementation
    await Future.delayed(const Duration(milliseconds: 1500));
    
    final mockResponse = _mockResponses[_mockIndex % _mockResponses.length];
    _mockIndex++;
    
    return ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      content: mockResponse,
      isUser: false,
      timestamp: DateTime.now(),
    );
  }

  /// Get chat history
  static Future<List<ChatSession>> getChatHistory() async {
    // TODO: Replace with real API call
    // final response = await ApiClient.get(ApiConstants.aiChatEndpoint);
    // return (response as List).map((e) => ChatSession.fromJson(e)).toList();
    
    return [];
  }

  /// Create new chat session
  static Future<ChatSession> createChatSession() async {
    // TODO: Replace with real API call
    // final response = await ApiClient.post(ApiConstants.aiChatEndpoint, data: {});
    // return ChatSession.fromJson(response);
    
    return ChatSession(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: 'New Chat',
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
  }

  /// Delete chat session
  static Future<void> deleteChatSession(String sessionId) async {
    // TODO: Replace with real API call
    // await ApiClient.delete('${ApiConstants.aiChatEndpoint}/$sessionId');
  }

  /// Update chat session title
  static Future<ChatSession> updateChatSessionTitle(String sessionId, String title) async {
    // TODO: Replace with real API call
    // final response = await ApiClient.put('${ApiConstants.aiChatEndpoint}/$sessionId', data: {'title': title});
    // return ChatSession.fromJson(response);
    
    return ChatSession(
      id: sessionId,
      title: title,
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
  }
}