import 'package:drinks_kitty/features/auth/data/auth_repository.dart';
import 'package:drinks_kitty/features/groups/data/group_repository.dart';
import 'package:drinks_kitty/features/groups/presentation/group_dashboard_card.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class GroupHubScreen extends StatelessWidget {
  const GroupHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthRepository>();
    final groupRepo = context.watch<GroupRepository>();
    final user = auth.currentUser;

    if (user == null) return const SizedBox.shrink();

    return Scaffold(
      appBar: AppBar(title: const Text('Drinks Kitty')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    icon: const Icon(Icons.add),
                    label: const Text('Create group'),
                    onPressed: () => _createGroup(context, user.uid),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.group_add),
                    label: const Text('Join group'),
                    onPressed: () => _joinGroup(context, user.uid),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            StreamBuilder(
              stream: groupRepo.watchGroups(user.uid),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                final groups = snapshot.data ?? [];
                if (groups.isEmpty) {
                  return const Expanded(
                    child: Center(
                      child: Text('No groups yet. Create one to get started.'),
                    ),
                  );
                }

                if (groupRepo.activeGroup == null) {
                  groupRepo.selectGroup(groups.first);
                }

                final selected = groupRepo.activeGroup;
                return Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      DropdownButtonFormField<String>(
                        value: selected?.id,
                        decoration: const InputDecoration(labelText: 'Active group'),
                        items: groups
                            .map(
                              (group) => DropdownMenuItem(
                                value: group.id,
                                child: Text(group.name),
                              ),
                            )
                            .toList(),
                        onChanged: (value) {
                          final group = groups.firstWhere((it) => it.id == value);
                          groupRepo.selectGroup(group);
                        },
                      ),
                      const SizedBox(height: 16),
                      if (selected != null)
                        GroupDashboardCard(
                          groupName: selected.name,
                          balance: selected.balance,
                          membersCount: selected.members.length,
                        ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _createGroup(BuildContext context, String uid) async {
    final controller = TextEditingController();
    final repo = context.read<GroupRepository>();
    await showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Create Group'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(labelText: 'Group name'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          FilledButton(
            onPressed: () async {
              await repo.createGroup(name: controller.text.trim(), ownerId: uid);
              if (context.mounted) Navigator.pop(context);
            },
            child: const Text('Create'),
          ),
        ],
      ),
    );
  }

  Future<void> _joinGroup(BuildContext context, String uid) async {
    final controller = TextEditingController();
    final repo = context.read<GroupRepository>();
    await showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Join Group'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(labelText: 'Group ID'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          FilledButton(
            onPressed: () async {
              await repo.joinGroup(groupId: controller.text.trim(), userId: uid);
              if (context.mounted) Navigator.pop(context);
            },
            child: const Text('Join'),
          ),
        ],
      ),
    );
  }
}
