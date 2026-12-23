import 'package:equatable/equatable.dart';
import '../../../cart/domain/entities/cart_entity.dart';

class OrderEntity extends Equatable {
  final String id;
  final List<CartItemEntity> items;
  final double subtotal;
  final double shippingFee;
  final double tax;
  final double total;
  final String fullName;
  final String phone;
  final String city;
  final String streetAddress;
  final String notes;
  final String paymentMethod;
  final String status;
  final DateTime createdAt;

  const OrderEntity({
    required this.id,
    required this.items,
    required this.subtotal,
    required this.shippingFee,
    required this.tax,
    required this.total,
    required this.fullName,
    required this.phone,
    required this.city,
    required this.streetAddress,
    this.notes = '',
    this.paymentMethod = 'COD',
    this.status = 'Pending',
    required this.createdAt,
  });

  @override
  List<Object?> get props => [id, total, status, createdAt];
}
