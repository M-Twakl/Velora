import 'package:equatable/equatable.dart';
import '../../domain/entities/product_entity.dart';

sealed class ProductsState extends Equatable {
  const ProductsState();

  @override
  List<Object?> get props => [];
}

final class ProductsInitial extends ProductsState {
  const ProductsInitial();
}

final class ProductsLoading extends ProductsState {
  const ProductsLoading();
}

final class ProductsSuccess extends ProductsState {
  final List<ProductEntity> products;
  const ProductsSuccess(this.products);

  @override
  List<Object?> get props => [products];
}

final class ProductsFailure extends ProductsState {
  final String message;
  const ProductsFailure(this.message);

  @override
  List<Object?> get props => [message];
}
