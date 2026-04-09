abstract class PaymentGateway {
  Future<PaymentResult> charge({
    required String userId,
    required double amount,
    required String currency,
  });

  Future<PaymentResult> payout({
    required String userId,
    required double amount,
    required String currency,
  });
}

class PaymentResult {
  PaymentResult({required this.success, required this.reference, this.message});

  final bool success;
  final String reference;
  final String? message;
}
