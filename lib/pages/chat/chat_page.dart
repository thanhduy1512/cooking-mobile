import 'package:flutter/material.dart';
import '../../models/message.dart';
import '../../models/chat_session.dart';
import 'widgets/message_bubble.dart';
import 'widgets/chat_drawer.dart';
import 'data/mock_chat_data.dart';
import 'data/mock_sessions.dart';

class ChatPage extends StatefulWidget {
  final Function(String recipeId)? onStartCooking;
  
  const ChatPage({super.key, this.onStartCooking});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final TextEditingController _inputController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  
  final List<ChatSession> _chatSessions = MockSessions.getSessions();
  late final Map<String, List<Message>> _sessionMessages;
  String? _currentSessionId;

  @override
  void initState() {
    super.initState();
    _sessionMessages = MockChatData.getSessionMessages(
      (recipeId) => widget.onStartCooking?.call(recipeId),
    );
  }

  List<Message> get _currentMessages {
    if (_currentSessionId == null) {
      return MockChatData.getInitialMessages();
    }
    return _sessionMessages[_currentSessionId] ?? MockChatData.getInitialMessages();
  }

  void _sendMessage(String text) {
    if (text.trim().isEmpty) return;
    
    if (_currentSessionId == null) {
      final now = DateTime.now();
      final sessionId = 'new_${now.millisecondsSinceEpoch}';
      setState(() {
        _currentSessionId = sessionId;
        _chatSessions.insert(0, ChatSession(
          id: sessionId,
          title: text.length > 30 ? '${text.substring(0, 30)}...' : text,
          description: text,
          createdAt: now,
          updatedAt: now,
        ));
        _sessionMessages[sessionId] = MockChatData.getInitialMessages();
      });
    }
    
    final userMsg = Message(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      content: text,
      role: MessageRole.user,
    );
    
    setState(() {
      _sessionMessages[_currentSessionId]?.add(userMsg);
    });
    
    _inputController.clear();
    _scrollToBottom();
    
    Future.delayed(const Duration(milliseconds: 500), () {
      final assistantMsg = Message(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        content: 'Got it! I can help you cook "$text". What would you like to know?',
        role: MessageRole.assistant,
        actions: [
          MessageAction(
            id: 'start',
            label: 'Start Cooking',
            onTap: () => widget.onStartCooking?.call('mushroom_pasta'),
          ),
        ],
      );
      setState(() {
        _sessionMessages[_currentSessionId]?.add(assistantMsg);
      });
      _scrollToBottom();
    });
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
  
  void _loadSession(String sessionId) {
    setState(() {
      _currentSessionId = sessionId;
    });
  }

  void _createNewChat() {
    setState(() {
      _currentSessionId = null;
    });
  }

  @override
  void dispose() {
    _inputController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () => _scaffoldKey.currentState?.openDrawer(),
        ),
        title: const Text('Cooking Assistant'),
        elevation: 0,
      ),
      drawer: ChatDrawer(
        chatSessions: _chatSessions,
        currentSessionId: _currentSessionId,
        onSessionSelected: _loadSession,
        onNewChat: _createNewChat,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                controller: _scrollController,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Column(
                  children: _currentMessages.map((message) => MessageBubble(message: message)).toList(),
                ),
              ),
            ),
            Material(
              color: Theme.of(context).scaffoldBackgroundColor,
              child: Container(
                decoration: BoxDecoration(
                  border: Border(
                    top: BorderSide(color: Colors.grey.shade300),
                  ),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _inputController,
                        decoration: InputDecoration(
                          hintText: 'Type a dish name…',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(24),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                        ),
                        textCapitalization: TextCapitalization.sentences,
                        onSubmitted: _sendMessage,
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      onPressed: () => _sendMessage(_inputController.text),
                      icon: const Icon(Icons.send),
                      style: IconButton.styleFrom(
                        backgroundColor: Theme.of(context).colorScheme.primary,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.all(12),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

