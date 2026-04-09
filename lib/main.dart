import 'package:drinks_kitty/app.dart';
import 'package:drinks_kitty/core/services/firebase_service.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await FirebaseService.initialize();
  runApp(const DrinksKittyApp());
}
