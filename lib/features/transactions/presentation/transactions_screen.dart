import 'package:drinks_kitty/core/models/kitty_transaction.dart';
import 'package:drinks_kitty/core/services/payment/payment_gateway.dart';
import 'package:drinks_kitty/features/auth/data/auth_repository.dart';
import 'package:drinks_kitty/features/groups/data/group_repository.dart';
import 'package:drinks_kitty/features/transactions/data/transaction_repository.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class TransactionsScreen extends StatelessWidget {
  const TransactionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final group = context.watch<GroupRepository>().activeGroup;
    final user = context.watch<AuthRepository>().currentUser;
    if (group == null || user == null) {
      return const Scaffold(
        body: Center(child: Text('Choose a group from Home first.')),
      );
    }

    final repo = context.watch<TransactionRepository>();
    return Scaffold(
      appBar: AppBar(title: const Text('Transactions')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddDialog(context, group.id, user.uid, user.email ?? 'User'),
        icon: const Icon(Icons.add),
        label: const Text('Add'),
      ),
      body: StreamBuilder(
        stream: repo.watchTransactions(group.id),
        builder: (context, snapshot) {
          final items = snapshot.data ?? [];
          if (items.isEmpty) {
            return const Center(child: Text('No transactions yet.'));
          }
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemBuilder: (_, index) {
              final tx = items[index];
              final positive = tx.type == TransactionType.topUp;
              return ListTile(
                tileColor: Colors.white,
                title: Text(tx.note),
                subtitle: Text('${tx.userName} • ${DateFormat.yMMMd().add_jm().format(tx.createdAt)}'),
                trailing: Text(
                  '${positive ? '+' : '-'}${NumberFormat.currency(symbol: '\$').format(tx.amount)}',
                  style: TextStyle(
                    color: positive ? Colors.green : Colors.red,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              );
            },
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemCount: items.length,
          );
        },
      ),
    );
  }

  Future<void> _showAddDialog(
    BuildContext context,
    String groupId,
    String userId,
    String userName,
  ) async {
    final amountController = TextEditingController();
    final noteController = TextEditingController();
    var type = TransactionType.topUp;
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) {
          return AlertDialog(
            title: const Text('Add transaction'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SegmentedButton<TransactionType>(
                  segments: const [
                    ButtonSegment(value: TransactionType.topUp, label: Text('Add money')),
                    ButtonSegment(value: TransactionType.spend, label: Text('Log spend')),
                  ],
                  selected: {type},
                  onSelectionChanged: (selection) {
                    setDialogState(() => type = selection.first);
                  },
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: amountController,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(labelText: 'Amount'),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: noteController,
                  decoration: const InputDecoration(labelText: 'Note'),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: const Text('Cancel'),
              ),
              FilledButton(
                onPressed: () async {
                  final amount = double.tryParse(amountController.text.trim()) ?? 0;
                  if (amount <= 0) return;

                  if (type == TransactionType.topUp) {
                    final gateway = context.read<PaymentGateway>();
                    final result = await gateway.charge(
                      userId: userId,
                      amount: amount,
                      currency: 'USD',
                    );
                    if (!result.success) return;
                  }

                  await context.read<TransactionRepository>().addTransaction(
                        groupId: groupId,
                        userName: userName,
                        amount: amount,
                        type: type,
                        note: noteController.text.trim().isEmpty
                            ? (type == TransactionType.topUp ? 'Top-up' : 'Spend')
                            : noteController.text.trim(),
                      );

                  if (dialogContext.mounted) Navigator.pop(dialogContext);
                },
                child: const Text('Save'),
              ),
            ],
          );
        },
      ),
    );
  }
}
