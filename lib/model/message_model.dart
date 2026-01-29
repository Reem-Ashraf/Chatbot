class MessageModel {
  final bool isUser;
  final String content;
  final DateTime timestamp;

  MessageModel({
    required this.isUser,
    required this.content,
    required this.timestamp,
  });
}
