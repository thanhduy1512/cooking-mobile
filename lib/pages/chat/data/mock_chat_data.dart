import '../../../models/message.dart';

class MockChatData {
  static List<Message> getInitialMessages() {
    return [
      Message(id: '1', content: "Hi! Tell me a dish you'd like to cook (e.g. 'mushroom pasta').", role: MessageRole.assistant),
    ];
  }

  static Map<String, List<Message>> getSessionMessages(Function(String recipeId) onStartCooking) {
    return {
      '1': [
        Message(id: '1', content: "Hi! Tell me a dish you'd like to cook (e.g. 'mushroom pasta').", role: MessageRole.assistant),
        Message(id: '2', content: 'Mushroom pasta', role: MessageRole.user),
        Message(id: '3', content: 'Great choice! Here\'s a recipe for creamy mushroom pasta.', role: MessageRole.assistant, actions: [
          MessageAction(id: 'start', label: 'Start Cooking', onTap: () => onStartCooking('mushroom_pasta')),
        ]),
      ],
      '2': [
        Message(id: '1', content: "Hi! Tell me a dish you'd like to cook (e.g. 'mushroom pasta').", role: MessageRole.assistant),
        Message(id: '2', content: 'Chicken curry', role: MessageRole.user),
        Message(id: '3', content: 'I\'d love to help you make a delicious chicken curry!', role: MessageRole.assistant, actions: [
          MessageAction(id: 'start', label: 'Start Cooking', onTap: () => onStartCooking('chicken_curry')),
        ]),
      ],
      '3': [
        Message(id: '1', content: "Hi! Tell me a dish you'd like to cook (e.g. 'mushroom pasta').", role: MessageRole.assistant),
        Message(id: '2', content: 'Chocolate cake', role: MessageRole.user),
        Message(id: '3', content: 'Here\'s a fantastic recipe for a moist chocolate cake.', role: MessageRole.assistant, actions: [
          MessageAction(id: 'start', label: 'Start Cooking', onTap: () => onStartCooking('chocolate_cake')),
        ]),
      ],
    };
  }
}

