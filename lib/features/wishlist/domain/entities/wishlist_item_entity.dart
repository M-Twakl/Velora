import 'package:equatable/equatable.dart';
import '../../../products/domain/entities/product_entity.dart';

class WishlistItemEntity extends Equatable {
  final int productId;
  final String title;
  final double price;
  final String thumbnail;
  final String category;
  final double rating;
  final String description;

  const WishlistItemEntity({
    required this.productId,
    required this.title,
    required this.price,
    required this.thumbnail,
    required this.category,
    required this.rating,
    required this.description,
  });

  ProductEntity toProductEntity() {
    return ProductEntity(
      id: productId,
      title: title,
      description: description,
      category: category,
      price: price,
      discountPercentage: 0,
      rating: rating,
      stock: 10,
      tags: const [],
      thumbnail: thumbnail,
      images: thumbnail.isNotEmpty ? [thumbnail] : const [],
      reviews: const [],
    );
  }

  @override
  List<Object?> get props => [productId, title, price, thumbnail];
}
