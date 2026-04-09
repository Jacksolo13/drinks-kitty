import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class GroupDashboardCard extends StatelessWidget {
  const GroupDashboardCard({
    super.key,
    required this.groupName,
    required this.balance,
    required this.membersCount,
  });

  final String groupName;
  final double balance;
  final int membersCount;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(groupName, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(
              NumberFormat.currency(symbol: '\$').format(balance),
              style: Theme.of(context)
                  .textTheme
                  .headlineMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('$membersCount members • Recent activity in Transactions tab'),
          ],
        ),
      ),
    );
  }
}
