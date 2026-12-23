import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../products/domain/entities/product_entity.dart';
import '../../domain/entities/cart_entity.dart';
import '../models/cart_item_dto.dart';

abstract class CartRemoteDataSource {
  Future<CartEntity> getCart();
  Future<CartEntity> addToCart({
    required ProductEntity product,
    int quantity = 1,
    String? selectedSize,
  });
  Future<CartEntity> updateQuantity({
    required int productId,
    required int quantity,
    String? selectedSize,
  });
  Future<CartEntity> removeFromCart({
    required int productId,
    String? selectedSize,
  });
  Future<CartEntity> clearCart();
}

class CartRemoteDataSourceImpl implements CartRemoteDataSource {
  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;

  CartRemoteDataSourceImpl({
    required FirebaseFirestore firestore,
    required FirebaseAuth auth,
  }) : _firestore = firestore,
       _auth = auth;

  CollectionReference<Map<String, dynamic>> _cartCol() {
    final uid = _auth.currentUser?.uid;
    if (uid == null) {
      throw StateError('User must be authenticated to access cart');
    }
    return _firestore.collection('users').doc(uid).collection('cart');
  }

  @override
  Future<CartEntity> getCart() async {
    final snap = await _cartCol().get();
    final items = snap.docs
        .map((doc) => CartItemDto.fromFirestore(doc.data()))
        .where((item) => item.quantity > 0)
        .toList();
    return CartEntity(items: items);
  }

  @override
  Future<CartEntity> addToCart({
    required ProductEntity product,
    int quantity = 1,
    String? selectedSize,
  }) async {
    final docKey = '${product.id}_${selectedSize ?? 'default'}';
    final ref = _cartCol().doc(docKey);
    final existing = await ref.get();

    if (existing.exists) {
      final currentQty = (existing.data()?['quantity'] as num?)?.toInt() ?? 0;
      await ref.update({
        'quantity': currentQty + quantity,
        'updatedAt': DateTime.now().toIso8601String(),
      });
    } else {
      final dto = CartItemDto(
        productId: product.id,
        title: product.title,
        price: product.price,
        quantity: quantity,
        thumbnail: product.thumbnail,
        selectedSize: selectedSize,
      );
      await ref.set(dto.toFirestore());
    }
    return getCart();
  }

  @override
  Future<CartEntity> updateQuantity({
    required int productId,
    required int quantity,
    String? selectedSize,
  }) async {
    final docKey = '${productId}_${selectedSize ?? 'default'}';
    final ref = _cartCol().doc(docKey);
    if (quantity <= 0) {
      await ref.delete();
    } else {
      await ref.update({
        'quantity': quantity,
        'updatedAt': DateTime.now().toIso8601String(),
      });
    }
    return getCart();
  }

  @override
  Future<CartEntity> removeFromCart({
    required int productId,
    String? selectedSize,
  }) async {
    final docKey = '${productId}_${selectedSize ?? 'default'}';
    await _cartCol().doc(docKey).delete();
    return getCart();
  }

  @override
  Future<CartEntity> clearCart() async {
    final snap = await _cartCol().get();
    final batch = _firestore.batch();
    for (final doc in snap.docs) {
      batch.delete(doc.reference);
    }
    await batch.commit();
    return const CartEntity(items: []);
  }
}
