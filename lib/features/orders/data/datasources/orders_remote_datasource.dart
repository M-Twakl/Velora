import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../cart/data/models/cart_item_dto.dart';
import '../../../cart/domain/entities/cart_entity.dart';
import '../../domain/entities/order_entity.dart';

abstract class OrdersRemoteDataSource {
  Future<OrderEntity> placeOrder({
    required List<CartItemEntity> items,
    required double subtotal,
    required double shippingFee,
    required double tax,
    required double total,
    required String fullName,
    required String phone,
    required String city,
    required String streetAddress,
    String notes = '',
  });

  Future<List<OrderEntity>> getOrders();
}

class OrdersRemoteDataSourceImpl implements OrdersRemoteDataSource {
  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;

  OrdersRemoteDataSourceImpl({
    required FirebaseFirestore firestore,
    required FirebaseAuth auth,
  }) : _firestore = firestore,
       _auth = auth;

  CollectionReference<Map<String, dynamic>> _ordersCol() {
    final uid = _auth.currentUser?.uid;
    if (uid == null) {
      throw StateError('User must be authenticated');
    }
    return _firestore.collection('users').doc(uid).collection('orders');
  }

  @override
  Future<OrderEntity> placeOrder({
    required List<CartItemEntity> items,
    required double subtotal,
    required double shippingFee,
    required double tax,
    required double total,
    required String fullName,
    required String phone,
    required String city,
    required String streetAddress,
    String notes = '',
  }) async {
    final docRef = _ordersCol().doc();
    final shortId = docRef.id.substring(0, 8).toUpperCase();
    final now = DateTime.now();

    final itemMaps = items
        .map(
          (i) => CartItemDto(
            productId: i.productId,
            title: i.title,
            price: i.price,
            quantity: i.quantity,
            thumbnail: i.thumbnail,
            selectedSize: i.selectedSize,
          ).toFirestore(),
        )
        .toList();

    await docRef.set({
      'id': shortId,
      'items': itemMaps,
      'subtotal': subtotal,
      'shippingFee': shippingFee,
      'tax': tax,
      'total': total,
      'fullName': fullName.trim(),
      'phone': phone.trim(),
      'city': city.trim(),
      'streetAddress': streetAddress.trim(),
      'notes': notes.trim(),
      'paymentMethod': 'COD',
      'status': 'Pending',
      'createdAt': now.toIso8601String(),
    });

    return OrderEntity(
      id: shortId,
      items: items,
      subtotal: subtotal,
      shippingFee: shippingFee,
      tax: tax,
      total: total,
      fullName: fullName.trim(),
      phone: phone.trim(),
      city: city.trim(),
      streetAddress: streetAddress.trim(),
      notes: notes.trim(),
      createdAt: now,
    );
  }

  @override
  Future<List<OrderEntity>> getOrders() async {
    final snap = await _ordersCol()
        .orderBy('createdAt', descending: true)
        .get();
    return snap.docs.map((doc) {
      final d = doc.data();
      final rawItems = (d['items'] as List?) ?? [];
      final items = rawItems
          .whereType<Map<String, dynamic>>()
          .map(CartItemDto.fromFirestore)
          .toList();
      return OrderEntity(
        id: (d['id'] as String?) ?? doc.id.substring(0, 8).toUpperCase(),
        items: items,
        subtotal: (d['subtotal'] as num?)?.toDouble() ?? 0.0,
        shippingFee: (d['shippingFee'] as num?)?.toDouble() ?? 0.0,
        tax: (d['tax'] as num?)?.toDouble() ?? 0.0,
        total: (d['total'] as num?)?.toDouble() ?? 0.0,
        fullName: (d['fullName'] as String?) ?? '',
        phone: (d['phone'] as String?) ?? '',
        city: (d['city'] as String?) ?? '',
        streetAddress: (d['streetAddress'] as String?) ?? '',
        notes: (d['notes'] as String?) ?? '',
        paymentMethod: (d['paymentMethod'] as String?) ?? 'COD',
        status: (d['status'] as String?) ?? 'Pending',
        createdAt:
            DateTime.tryParse((d['createdAt'] as String?) ?? '') ??
            DateTime.now(),
      );
    }).toList();
  }
}
