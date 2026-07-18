class ChatHistory {
  final String id;
  final String title;
  final DateTime createdAt;

  ChatHistory({required this.id, required this.title, required this.createdAt});

  Map<String, dynamic> toJson() {
    return {"id": id, "title": title, "createdAt": createdAt.toIso8601String()};
  }

  factory ChatHistory.fromJson(Map<String, dynamic> json) {
    return ChatHistory(
      id: json["id"],
      title: json["title"],
      createdAt: DateTime.parse(json["createdAt"]),
    );
  }
}
