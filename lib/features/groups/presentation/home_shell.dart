import 'package:drinks_kitty/features/chat/presentation/chat_screen.dart';
import 'package:drinks_kitty/features/groups/presentation/group_hub_screen.dart';
import 'package:drinks_kitty/features/profile/presentation/profile_screen.dart';
import 'package:drinks_kitty/features/transactions/presentation/transactions_screen.dart';
import 'package:flutter/material.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final pages = const [
      GroupHubScreen(),
      TransactionsScreen(),
      ChatScreen(),
      ProfileScreen(),
    ];

    return Scaffold(
      body: pages[_index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.receipt_long), label: 'Transactions'),
          NavigationDestination(icon: Icon(Icons.forum_outlined), label: 'Chat'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
        onDestinationSelected: (index) => setState(() => _index = index),
      ),
    );
  }
}
