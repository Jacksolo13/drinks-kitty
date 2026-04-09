import 'package:drinks_kitty/core/services/payment/mock_payment_gateway.dart';
import 'package:drinks_kitty/core/services/payment/payment_gateway.dart';
import 'package:drinks_kitty/core/theme/app_theme.dart';
import 'package:drinks_kitty/features/auth/data/auth_repository.dart';
import 'package:drinks_kitty/features/auth/presentation/auth_gate.dart';
import 'package:drinks_kitty/features/chat/data/chat_repository.dart';
import 'package:drinks_kitty/features/groups/data/group_repository.dart';
import 'package:drinks_kitty/features/transactions/data/transaction_repository.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DrinksKittyApp extends StatelessWidget {
  const DrinksKittyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<PaymentGateway>(create: (_) => MockPaymentGateway()),
        ChangeNotifierProvider(create: (_) => AuthRepository()),
        ChangeNotifierProvider(create: (_) => GroupRepository()),
        ChangeNotifierProvider(create: (_) => TransactionRepository()),
        ChangeNotifierProvider(create: (_) => ChatRepository()),
      ],
      child: MaterialApp(
        title: 'Drinks Kitty',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: const AuthGate(),
      ),
    );
  }
}
