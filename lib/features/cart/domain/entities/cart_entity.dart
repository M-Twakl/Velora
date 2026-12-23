import 'package:equatable/equatable.dart';

class CartItemEntity extends Equatable {
  final int productId;
  final String title;
  final double price;
  final int quantity;
  final String thumbnail;
  final String? selectedSize;

  const CartItemEntity({
    required this.productId,
    required this.title,
    required this.price,
    required this.quantity,
    required this.thumbnail,
    this.selectedSize,
  });

  String get docKey => '${productId}_${selectedSize ?? 'default'}';

  double get lineTotal => price * quantity;

  CartItemEntity copyWith({int? quantity}) {
    return CartItemEntity(
      productId: productId,
      title: title,
      price: price,
      quantity: quantity ?? this.quantity,
      thumbnail: thumbnail,
      selectedSize: selectedSize,
    );
  }

  @override
  List<Object?> get props => [
    productId,
    title,
    price,
    quantity,
    thumbnail,
    selectedSize,
  ];
}

class CartEntity extends Equatable {
  final List<CartItemEntity> items;

  const CartEntity({this.items = const []});

  bool get isEmpty => items.isEmpty;

  int get totalItemsCount =>
      items.fold<int>(0, (sum, item) => sum + item.quantity);

  double get subtotal =>
      items.fold<double>(0.0, (sum, item) => sum + item.lineTotal);

  double get shippingFee {
    if (items.isEmpty) return 0.0;
    return subtotal > 200 ? 0.0 : 15.0;
  }

  double get estimatedTax => subtotal * 0.05;

  double get total => subtotal + shippingFee + estimatedTax;

  @override
  List<Object?> get props => [items];
}
