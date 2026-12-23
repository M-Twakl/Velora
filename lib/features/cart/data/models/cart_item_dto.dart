import '../../domain/entities/cart_entity.dart';

class CartItemDto extends CartItemEntity {
  const CartItemDto({
    required super.productId,
    required super.title,
    required super.price,
    required super.quantity,
    required super.thumbnail,
    super.selectedSize,
  });

  factory CartItemDto.fromFirestore(Map<String, dynamic> map) {
    return CartItemDto(
      productId: (map['productId'] as num?)?.toInt() ?? 0,
      title: (map['title'] as String?) ?? '',
      price: (map['price'] as num?)?.toDouble() ?? 0.0,
      quantity: (map['quantity'] as num?)?.toInt() ?? 1,
      thumbnail: (map['thumbnail'] as String?) ?? '',
      selectedSize: map['selectedSize'] as String?,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'productId': productId,
      'title': title,
      'price': price,
      'quantity': quantity,
      'thumbnail': thumbnail,
      'selectedSize': selectedSize,
      'updatedAt': DateTime.now().toIso8601String(),
    };
  }
}
