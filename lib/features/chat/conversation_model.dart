import 'chat_model.dart';

class Conversation {
  final String id;
  final String title;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<ChatMessage> messages;
  final bool isPinned;

  const Conversation({
    required this.id,
    required this.title,
    required this.createdAt,
    required this.updatedAt,
    required this.messages,
    this.isPinned = false,
  });

  String get lastMessage {
    if (messages.isEmpty) {
      return "New conversation";
    }

    return messages.last.text;
  }

  int get messageCount => messages.length;

  Conversation copyWith({
    String? id,
    String? title,
    DateTime? createdAt,
    DateTime? updatedAt,
    List<ChatMessage>? messages,
    bool? isPinned,
  }) {
    return Conversation(
      id: id ?? this.id,
      title: title ?? this.title,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      messages: messages ?? this.messages,
      isPinned: isPinned ?? this.isPinned,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "title": title,
      "createdAt": createdAt.toIso8601String(),
      "updatedAt": updatedAt.toIso8601String(),
      "isPinned": isPinned,
      "messages":
          messages.map((message) {
            return {
              "id": message.id,
              "text": message.text,
              "isUser": message.isUser,
              "timestamp": message.timestamp.toIso8601String(),
              "isTyping": message.isTyping,
            };
          }).toList(),
    };
  }

  factory Conversation.fromJson(Map<String, dynamic> json) {
    final messageList = (json["messages"] ?? []) as List<dynamic>;

    return Conversation(
      id:
          json["id"]?.toString() ??
          DateTime.now().millisecondsSinceEpoch.toString(),

      title: json["title"]?.toString() ?? "New Chat",

      createdAt:
          DateTime.tryParse(json["createdAt"]?.toString() ?? "") ??
          DateTime.now(),

      updatedAt:
          DateTime.tryParse(json["updatedAt"]?.toString() ?? "") ??
          DateTime.now(),

      isPinned: json["isPinned"] ?? false,

      messages:
          messageList.map((item) {
            return ChatMessage(
              id:
                  item["id"]?.toString() ??
                  DateTime.now().millisecondsSinceEpoch.toString(),

              text: item["text"]?.toString() ?? "",

              isUser: item["isUser"] ?? false,

              timestamp:
                  DateTime.tryParse(item["timestamp"]?.toString() ?? "") ??
                  DateTime.now(),

              isTyping: item["isTyping"] ?? false,
            );
          }).toList(),
    );
  }
}
