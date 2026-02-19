import '../domain/entities/order.dart';
import '../domain/repositories/marketplace_repository.dart';

class PlaceOrderUseCase {
  const PlaceOrderUseCase(this.repository);

  final MarketplaceRepository repository;

  Future<Order> call({
    required String userId,
    required String addressId,
    required String paymentMethod,
  }) {
    return repository.placeOrder(
      userId: userId,
      addressId: addressId,
      paymentMethod: paymentMethod,
    );
  }
}
