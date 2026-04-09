# drinks-kitty

A Flutter + Firebase group drinks fund app scaffold.

## Features in this starter
- Email/password + Google auth
- Group creation + joining by group ID
- Dashboard card with group balance and member count
- Transactions: add money (mock payment) + log spending
- Basic real-time group chat
- Profile screen + sign out

## Architecture
```text
lib/
  main.dart
  app.dart
  core/
    models/
    services/
      payment/
    theme/
  features/
    auth/
    groups/
    transactions/
    chat/
    profile/
```

## Setup
1. Install Flutter and run:
   ```bash
   flutter pub get
   ```
2. Configure Firebase project and add apps (iOS/Android/Web as needed).
3. Run FlutterFire config:
   ```bash
   flutterfire configure
   ```
4. Enable providers in Firebase Console:
   - Email/Password
   - Google
5. Create Firestore indexes if prompted by query errors.
6. Launch:
   ```bash
   flutter run
   ```

## Next steps
- Replace `MockPaymentGateway` with `StripePaymentGateway` and `PayPalPaymentGateway`.
- Add settlement workflows and per-member balances.
- Add tests and CI.
