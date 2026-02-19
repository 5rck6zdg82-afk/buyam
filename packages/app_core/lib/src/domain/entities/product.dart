import 'package:equatable/equatable.dart';

class Product extends Equatable {
  const Product({
    required this.id,
    required this.vendorId,
    required this.name,
    required this.price,
    required this.stock,
    this.discountPercent = 0,
  });

  final String id;
  final String vendorId;
  final String name;
  final double price;
  final int stock;
  final double discountPercent;

  double get discountedPrice => price * (1 - (discountPercent / 100));

  @override
  List<Object?> get props => [id, vendorId, name, price, stock, discountPercent];
}
