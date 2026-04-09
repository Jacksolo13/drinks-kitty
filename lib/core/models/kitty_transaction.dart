enum TransactionType { topUp, spend }

class KittyTransaction {
  KittyTransaction({
    required this.id,
    required this.groupId,
    required this.userName,
    required this.amount,
    required this.type,
    required this.note,
    required this.createdAt,
  });

  final String id;
  final String groupId;
  final String userName;
  final double amount;
  final TransactionType type;
  final String note;
  final DateTime createdAt;
}
