import 'package:equatable/equatable.dart';
import '../../domain/entities/product_entity.dart';

sealed class SearchState extends Equatable {
  const SearchState();

  @override
  List<Object?> get props => [];
}

final class SearchInitial extends SearchState {
  const SearchInitial();
}

final class SearchLoading extends SearchState {
  const SearchLoading();
}

final class SearchSuccess extends SearchState {
  final List<ProductEntity> products;
  const SearchSuccess(this.products);

  @override
  List<Object?> get props => [products];
}

final class SearchFailure extends SearchState {
  final String message;
  const SearchFailure(this.message);

  @override
  List<Object?> get props => [message];
}
