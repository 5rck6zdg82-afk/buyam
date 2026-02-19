import '../entities/order.dart';
import '../entities/product.dart';

abstract interface class MarketplaceRepository {
  Future<List<Product>> fetchFeaturedProducts();
  Future<void> addToCart({required String userId, required String productId, required int quantity});
  Future<Order> placeOrder({required String userId, required String addressId, required String paymentMethod});
}
