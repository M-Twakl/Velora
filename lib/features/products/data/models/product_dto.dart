import '../../domain/entities/product_entity.dart';

class ProductDto extends ProductEntity {
  const ProductDto({
    required super.id,
    required super.title,
    required super.description,
    required super.category,
    required super.price,
    required super.discountPercentage,
    required super.rating,
    required super.stock,
    required super.tags,
    super.brand,
    required super.thumbnail,
    required super.images,
    required super.reviews,
  });

  factory ProductDto.fromJson(Map<String, dynamic> json) {
    final rawImages = (json['images'] as List?)
            ?.map((e) => e.toString())
            .toList() ??
        const <String>[];
    final thumbnail = (json['thumbnail'] as String?) ??
        (rawImages.isNotEmpty ? rawImages.first : '');

    return ProductDto(
      id: (json['id'] as num?)?.toInt() ?? 0,
      title: (json['title'] as String?) ?? '',
      description: (json['description'] as String?) ?? '',
      category: (json['category'] as String?) ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      discountPercentage:
          (json['discountPercentage'] as num?)?.toDouble() ?? 0.0,
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      stock: (json['stock'] as num?)?.toInt() ?? 0,
      tags: (json['tags'] as List?)?.map((e) => e.toString()).toList() ??
          const <String>[],
      brand: json['brand'] as String?,
      thumbnail: thumbnail,
      images: rawImages.isNotEmpty
          ? rawImages
          : (thumbnail.isNotEmpty ? [thumbnail] : const <String>[]),
      reviews: (json['reviews'] as List?)
              ?.whereType<Map<String, dynamic>>()
              .map(ReviewDto.fromJson)
              .toList() ??
          const <ReviewEntity>[],
    );
  }
}

class ReviewDto extends ReviewEntity {
  const ReviewDto({
    required super.rating,
    required super.comment,
    required super.date,
    required super.reviewerName,
  });

  factory ReviewDto.fromJson(Map<String, dynamic> json) {
    return ReviewDto(
      rating: (json['rating'] as num?)?.toInt() ?? 0,
      comment: (json['comment'] as String?) ?? '',
      date: DateTime.tryParse((json['date'] as String?) ?? '') ?? DateTime.now(),
      reviewerName: (json['reviewerName'] as String?) ?? 'Anonymous',
    );
  }
}

class CategoryDto extends CategoryEntity {
  const CategoryDto({required super.slug, required super.name});

  factory CategoryDto.fromJson(Map<String, dynamic> json) {
    return CategoryDto(
      slug: (json['slug'] as String?) ?? '',
      name: (json['name'] as String?) ?? '',
    );
  }
}
