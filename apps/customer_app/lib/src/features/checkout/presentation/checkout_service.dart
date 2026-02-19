enum PaymentMethod { card, paypal, mobileMoney, cashOnDelivery }

class CheckoutService {
  Future<void> placeSecureOrder({
    required String addressId,
    required PaymentMethod paymentMethod,
    required bool acceptFraudChecks,
  }) async {
    if (!acceptFraudChecks) {
      throw ArgumentError('Order requires fraud check consent.');
    }

    // In production this calls Cloud Function:
    // createPaymentIntent / createPayPalOrder / createMobileMoneyCheckout.
    await Future<void>.delayed(const Duration(milliseconds: 300));
  }
}
