import '../../../models/chat_session.dart';

class MockSessions {
  static List<ChatSession> getSessions() {
    return [
      ChatSession(
        id: '1',
        title: 'Mushroom Pasta',
        description: 'Great choice! Here\'s a recipe for creamy mushroom pasta.',
        createdAt: DateTime.now().subtract(const Duration(days: 2)),
        updatedAt: DateTime.now().subtract(const Duration(hours: 5)),
      ),
      ChatSession(
        id: '2',
        title: 'Chicken Curry',
        description: 'I\'d love to help you make a delicious chicken curry!',
        createdAt: DateTime.now().subtract(const Duration(days: 5)),
        updatedAt: DateTime.now().subtract(const Duration(days: 1)),
      ),
      ChatSession(
        id: '3',
        title: 'Chocolate Cake',
        description: 'Here\'s a fantastic recipe for a moist chocolate cake.',
        createdAt: DateTime.now().subtract(const Duration(days: 10)),
        updatedAt: DateTime.now().subtract(const Duration(days: 8)),
      ),
    ];
  }
}

