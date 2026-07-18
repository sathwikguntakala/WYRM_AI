import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'chat_model.dart';

final chatProvider = StateNotifierProvider<ChatNotifier, List<ChatMessage>>(
  (ref) => ChatNotifier(),
);

class ChatNotifier extends StateNotifier<List<ChatMessage>> {
  ChatNotifier() : super([]);

  // Load old conversation messages
  void loadMessages(List<ChatMessage> messages) {
    state = [...messages];
  }

  // Add new message
  void addMessage(ChatMessage message) {
    state = [...state, message];
  }

  // Update last AI streaming message
  void updateLastMessage(ChatMessage message) {
    if (state.isEmpty) {
      return;
    }

    final updated = [...state];

    updated[updated.length - 1] = message;

    state = updated;
  }

  // Streaming text append
  void appendToLastMessage(String chunk) {
    if (state.isEmpty) {
      return;
    }

    final updated = [...state];

    final last = updated.last;

    updated[updated.length - 1] = last.copyWith(text: last.text + chunk);

    state = updated;
  }

  // Clear current chat when creating new chat
  void clearChat() {
    state = [];
  }

  // Delete all messages
  void clearAllMessages() {
    state = [];
  }
}
