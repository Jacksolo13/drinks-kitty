class Group {
  Group({
    required this.id,
    required this.name,
    required this.members,
    required this.balance,
  });

  final String id;
  final String name;
  final List<String> members;
  final double balance;
}
