class ChatMessage {

  final String id;

  final String text;

  final bool isUser;

  final DateTime timestamp;

  final bool isTyping;

  final String? parentMessage;


  const ChatMessage({

    required this.id,

    required this.text,

    required this.isUser,

    required this.timestamp,

    this.isTyping = false,

    this.parentMessage,

  });



  ChatMessage copyWith({

    String? id,

    String? text,

    bool? isUser,

    DateTime? timestamp,

    bool? isTyping,

    String? parentMessage,

  }){


    return ChatMessage(

      id: id ?? this.id,

      text: text ?? this.text,

      isUser: isUser ?? this.isUser,

      timestamp: timestamp ?? this.timestamp,

      isTyping: isTyping ?? this.isTyping,

      parentMessage:
          parentMessage ?? this.parentMessage,

    );

  }



  Map<String,dynamic> toJson(){

    return {

      "id":id,

      "text":text,

      "isUser":isUser,

      "timestamp":
          timestamp.toIso8601String(),

      "isTyping":isTyping,

      "parentMessage":
          parentMessage,

    };

  }



  factory ChatMessage.fromJson(
      Map<String,dynamic> json){

    return ChatMessage(

      id: json["id"],

      text: json["text"],

      isUser: json["isUser"],

      timestamp:
          DateTime.parse(
              json["timestamp"]
          ),

      isTyping:
          json["isTyping"] ?? false,

      parentMessage:
          json["parentMessage"],

    );

  }

}