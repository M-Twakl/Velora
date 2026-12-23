import 'package:equatable/equatable.dart';

class ProductEntity extends Equatable {
  final int id;
  final String title;
  final String description;
  final String category;
  final double price;
  final double discountPercentage;
  final double rating;
  final int stock;
  final List<String> tags;
  final String? brand;
  final String thumbnail;
  final List<String> images;
  final List<ReviewEntity> reviews;

  const ProductEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.price,
    required this.discountPercentage,
    required this.rating,
    required this.stock,
    required this.tags,
    this.brand,
    required this.thumbnail,
    required this.images,
    required this.reviews,
  });

  @override
  List<Object?> get props => [
    id,
    title,
    category,
    price,
    rating,
    stock,
    thumbnail,
  ];
}

class ReviewEntity extends Equatable {
  final int rating;
  final String comment;
  final DateTime date;
  final String reviewerName;

  const ReviewEntity({
    required this.rating,
    required this.comment,
    required this.date,
    required this.reviewerName,
  });

  @override
  List<Object?> get props => [rating, comment, date, reviewerName];
}

class CategoryEntity extends Equatable {
  final String slug;
  final String name;

  const CategoryEntity({required this.slug, required this.name});

  @override
  List<Object?> get props => [slug, name];
}
