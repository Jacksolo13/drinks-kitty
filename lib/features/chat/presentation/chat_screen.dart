import 'package:drinks_kitty/features/auth/data/auth_repository.dart';
import 'package:drinks_kitty/features/chat/data/chat_repository.dart';
import 'package:drinks_kitty/features/groups/data/group_repository.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final group = context.watch<GroupRepository>().activeGroup;
    final user = context.watch<AuthRepository>().currentUser;

    if (group == null || user == null) {
      return const Scaffold(
        body: Center(child: Text('Choose a group from Home first.')),
      );
    }

    final repo = context.watch<ChatRepository>();
    return Scaffold(
      appBar: AppBar(title: Text('Group Chat • ${group.name}')),
      body: Column(
        children: [
          Expanded(
            child: StreamBuilder(
              stream: repo.watchMessages(group.id),
              builder: (context, snapshot) {
                final messages = snapshot.data ?? [];
                if (messages.isEmpty) {
                  return const Center(child: Text('No messages yet.'));
                }
                return ListView.builder(
                  reverse: true,
                  padding: const EdgeInsets.all(12),
                  itemCount: messages.length,
                  itemBuilder: (_, i) {
                    final message = messages[i];
                    return ListTile(
                      title: Text(message.text),
                      subtitle: Text(
                        '${message.sender} • ${DateFormat.Hm().format(message.createdAt)}',
                      ),
                    );
                  },
                );
              },
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      decoration: const InputDecoration(
                        hintText: 'Write a message…',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  FilledButton(
                    onPressed: () async {
                      final text = _controller.text.trim();
                      if (text.isEmpty) return;
                      await repo.sendMessage(
                        groupId: group.id,
                        sender: user.email ?? 'User',
                        text: text,
                      );
                      _controller.clear();
                    },
                    child: const Icon(Icons.send),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
