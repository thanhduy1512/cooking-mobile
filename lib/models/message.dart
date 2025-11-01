import 'package:flutter/material.dart';

class Message {
  final String id;
  final String content;
  final MessageRole role;
  final List<MessageAction>? actions;

  Message({
    required this.id,
    required this.content,
    required this.role,
    this.actions,
  });
}

enum MessageRole {
  user,
  assistant,
}

class MessageAction {
  final String id;
  final String label;
  final VoidCallback onTap;

  MessageAction({
    required this.id,
    required this.label,
    required this.onTap,
  });
}
