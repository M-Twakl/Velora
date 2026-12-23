import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../products/domain/entities/product_entity.dart';
import '../../domain/entities/wishlist_item_entity.dart';
import '../../domain/repositories/wishlist_repository.dart';

sealed class WishlistState extends Equatable {
  const WishlistState();
  @override
  List<Object?> get props => [];
}

final class WishlistInitial extends WishlistState {
  const WishlistInitial();
}

final class WishlistLoading extends WishlistState {
  const WishlistLoading();
}

final class WishlistLoaded extends WishlistState {
  final List<WishlistItemEntity> items;
  const WishlistLoaded(this.items);

  bool contains(int productId) => items.any((e) => e.productId == productId);

  @override
  List<Object?> get props => [items];
}

final class WishlistError extends WishlistState {
  final String message;
  const WishlistError(this.message);
  @override
  List<Object?> get props => [message];
}

class WishlistCubit extends Cubit<WishlistState> {
  final WishlistRepository _repository;

  WishlistCubit(this._repository) : super(const WishlistInitial());

  Future<void> getWishlist() async {
    emit(const WishlistLoading());
    final res = await _repository.getWishlist();
    res.fold(
      onFailure: (f) => emit(WishlistError(f.message)),
      onSuccess: (items) => emit(WishlistLoaded(items)),
    );
  }

  Future<bool> toggleWishlist(ProductEntity product) async {
    final wasSaved = isFavorite(product.id);
    final res = await _repository.toggleWishlist(product);
    res.fold(
      onFailure: (f) => emit(WishlistError(f.message)),
      onSuccess: (items) => emit(WishlistLoaded(items)),
    );
    return !wasSaved;
  }

  bool isFavorite(int productId) {
    final s = state;
    if (s is WishlistLoaded) {
      return s.contains(productId);
    }
    return false;
  }
}
