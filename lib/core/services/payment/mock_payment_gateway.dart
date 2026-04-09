import 'package:drinks_kitty/core/services/payment/payment_gateway.dart';

class MockPaymentGateway implements PaymentGateway {
  @override
  Future<PaymentResult> charge({
    required String userId,
    required double amount,
    required String currency,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    return PaymentResult(
      success: true,
      reference: 'mock_charge_${DateTime.now().millisecondsSinceEpoch}',
      message: 'Mock top-up successful.',
    );
  }

  @override
  Future<PaymentResult> payout({
    required String userId,
    required double amount,
    required String currency,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    return PaymentResult(
      success: true,
      reference: 'mock_payout_${DateTime.now().millisecondsSinceEpoch}',
      message: 'Mock payout queued.',
    );
  }
}
