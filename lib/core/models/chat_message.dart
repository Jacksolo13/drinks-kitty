class ChatMessage {
  ChatMessage({
    required this.id,
    required this.groupId,
    required this.sender,
    required this.text,
    required this.createdAt,
  });

  final String id;
  final String groupId;
  final String sender;
  final String text;
  final DateTime createdAt;
}
