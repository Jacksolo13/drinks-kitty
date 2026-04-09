import 'package:firebase_core/firebase_core.dart';

class FirebaseService {
  static Future<void> initialize() async {
    // Run `flutterfire configure` and add generated options when ready.
    await Firebase.initializeApp();
  }
}
