import 'package:flutter/material.dart';
import '../../../models/chat_session.dart';

class ChatDrawer extends StatelessWidget {
  final List<ChatSession> chatSessions;
  final String? currentSessionId;
  final Function(String sessionId) onSessionSelected;
  final VoidCallback onNewChat;

  const ChatDrawer({
    super.key,
    required this.chatSessions,
    this.currentSessionId,
    required this.onSessionSelected,
    required this.onNewChat,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.restaurant_menu,
                  size: 48,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(height: 8),
                Text(
                  'Chat History',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: chatSessions.length,
              itemBuilder: (context, index) {
                final session = chatSessions[index];
                final isSelected = currentSessionId == session.id;
                return ListTile(
                  selected: isSelected,
                  leading: const Icon(Icons.chat_bubble_outline),
                  title: Text(
                    session.title,
                    style: const TextStyle(fontWeight: FontWeight.w500),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Text(
                    session.description,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  onTap: () {
                    onSessionSelected(session.id);
                    Navigator.of(context).pop();
                  },
                );
              },
            ),
          ),
          Divider(color: Colors.grey.shade300),
          ListTile(
            leading: const Icon(Icons.add_circle_outline),
            title: const Text('New Chat'),
            onTap: () {
              onNewChat();
              Navigator.of(context).pop();
            },
          ),
        ],
      ),
    );
  }
}

