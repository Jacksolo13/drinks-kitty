import 'package:drinks_kitty/features/auth/data/auth_repository.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthRepository>();
    final user = auth.currentUser;

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(user?.email ?? 'Unknown user'),
            const SizedBox(height: 8),
            Text('UID: ${user?.uid ?? '-'}'),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: () => auth.signOut(),
              icon: const Icon(Icons.logout),
              label: const Text('Sign out'),
            ),
            const SizedBox(height: 24),
            const Text(
              'Payment providers are currently mocked via PaymentGateway. '
              'Integrate Stripe/PayPal by adding gateway implementations later.',
            ),
          ],
        ),
      ),
    );
  }
}
