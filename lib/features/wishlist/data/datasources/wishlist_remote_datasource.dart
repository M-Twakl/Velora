import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../products/domain/entities/product_entity.dart';
import '../../domain/entities/wishlist_item_entity.dart';

abstract class WishlistRemoteDataSource {
  Future<List<WishlistItemEntity>> getWishlist();
  Future<List<WishlistItemEntity>> toggleWishlist(ProductEntity product);
}

class WishlistRemoteDataSourceImpl implements WishlistRemoteDataSource {
  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;

  WishlistRemoteDataSourceImpl({
    required FirebaseFirestore firestore,
    required FirebaseAuth auth,
  }) : _firestore = firestore,
       _auth = auth;

  CollectionReference<Map<String, dynamic>> _wishlistCol() {
    final uid = _auth.currentUser?.uid;
    if (uid == null) {
      throw StateError('User must be authenticated');
    }
    return _firestore.collection('users').doc(uid).collection('wishlist');
  }

  @override
  Future<List<WishlistItemEntity>> getWishlist() async {
    final snap = await _wishlistCol().get();
    return snap.docs.map((doc) {
      final d = doc.data();
      return WishlistItemEntity(
        productId: (d['productId'] as num?)?.toInt() ?? 0,
        title: (d['title'] as String?) ?? '',
        price: (d['price'] as num?)?.toDouble() ?? 0.0,
        thumbnail: (d['thumbnail'] as String?) ?? '',
        category: (d['category'] as String?) ?? '',
        rating: (d['rating'] as num?)?.toDouble() ?? 0.0,
        description: (d['description'] as String?) ?? '',
      );
    }).toList();
  }

  @override
  Future<List<WishlistItemEntity>> toggleWishlist(ProductEntity product) async {
    final ref = _wishlistCol().doc(product.id.toString());
    final existing = await ref.get();
    if (existing.exists) {
      await ref.delete();
    } else {
      await ref.set({
        'productId': product.id,
        'title': product.title,
        'price': product.price,
        'thumbnail': product.thumbnail,
        'category': product.category,
        'rating': product.rating,
        'description': product.description,
        'createdAt': DateTime.now().toIso8601String(),
      });
    }
    return getWishlist();
  }
}
