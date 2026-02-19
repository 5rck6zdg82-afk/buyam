import 'package:equatable/equatable.dart';

enum OrderStatus { processing, accepted, shipped, delivered, cancelled, returned }

class Order extends Equatable {
  const Order({
    required this.id,
    required this.customerId,
    required this.vendorIds,
    required this.total,
    required this.status,
  });

  final String id;
  final String customerId;
  final List<String> vendorIds;
  final double total;
  final OrderStatus status;

  @override
  List<Object?> get props => [id, customerId, vendorIds, total, status];
}
