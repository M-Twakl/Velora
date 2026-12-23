class ChatMessageModel {
  final String text;
  final bool isUser;
  final DateTime timestamp;

  ChatMessageModel({
    required this.text,
    required this.isUser,
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();
}


class ChatResponseModel {
  final String reply;

  ChatResponseModel({required this.reply});

  factory ChatResponseModel.fromJson(Map<String, dynamic> json) {
    return ChatResponseModel(
      reply: json['reply'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'reply': reply,
    };
  }
}