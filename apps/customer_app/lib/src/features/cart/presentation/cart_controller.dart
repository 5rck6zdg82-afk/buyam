import 'package:flutter_riverpod/flutter_riverpod.dart';

class CartItem {
  const CartItem({required this.productId, required this.vendorId, required this.price, required this.quantity});

  final String productId;
  final String vendorId;
  final double price;
  final int quantity;

  CartItem copyWith({int? quantity}) => CartItem(
        productId: productId,
        vendorId: vendorId,
        price: price,
        quantity: quantity ?? this.quantity,
      );
}

class CartController extends StateNotifier<List<CartItem>> {
  CartController() : super(const []);

  void add(CartItem item) {
    final existingIndex = state.indexWhere((e) => e.productId == item.productId);
    if (existingIndex == -1) {
      state = [...state, item];
      return;
    }
    final updated = [...state];
    final old = updated[existingIndex];
    updated[existingIndex] = old.copyWith(quantity: old.quantity + item.quantity);
    state = updated;
  }

  void updateQuantity(String productId, int quantity) {
    state = [
      for (final item in state)
        if (item.productId == productId) item.copyWith(quantity: quantity) else item,
    ];
  }

  double get subtotal => state.fold(0, (sum, item) => sum + (item.price * item.quantity));
}

final cartProvider = StateNotifierProvider<CartController, List<CartItem>>((ref) => CartController());
