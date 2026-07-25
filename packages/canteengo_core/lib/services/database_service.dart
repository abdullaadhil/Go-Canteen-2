import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/app_user.dart';
import '../models/food_item.dart';
import '../models/app_order.dart';

final databaseServiceProvider = Provider<DatabaseService>((ref) {
  return DatabaseService(FirebaseFirestore.instance);
});

// Stream providers for UI
final menuStreamProvider = StreamProvider<List<FoodItem>>((ref) {
  return ref.watch(databaseServiceProvider).streamMenu();
});

final activeOrdersStreamProvider = StreamProvider<List<AppOrder>>((ref) {
  return ref.watch(databaseServiceProvider).streamActiveOrders();
});

class DatabaseService {
  final FirebaseFirestore _db;

  DatabaseService(this._db);

  // Users Collection
  Future<void> createUser(AppUser user) async {
    await _db.collection('users').doc(user.id).set(user.toJson());
  }

  Future<AppUser?> getUser(String uid) async {
    final doc = await _db.collection('users').doc(uid).get();
    if (doc.exists) {
      return AppUser.fromJson(doc.data()!);
    }
    return null;
  }

  // Menu Collection
  Stream<List<FoodItem>> streamMenu() {
    return _db.collection('menu').snapshots().map((snapshot) {
      return snapshot.docs.map((doc) => FoodItem.fromJson(doc.data())).toList();
    });
  }

  Future<void> updateFoodAvailability(String foodId, bool isAvailable) async {
    await _db.collection('menu').doc(foodId).update({'isAvailable': isAvailable});
  }

  // Orders Collection
  Future<void> placeOrder(AppOrder order) async {
    await _db.collection('orders').doc(order.id).set(order.toJson());
  }

  Stream<List<AppOrder>> streamActiveOrders() {
    return _db.collection('orders')
        .where('status', whereIn: ['pending', 'accepted', 'preparing', 'ready'])
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) => AppOrder.fromJson(doc.data())).toList();
    });
  }

  Stream<List<AppOrder>> streamUserOrders(String userId) {
    return _db.collection('orders')
        .where('userId', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) => AppOrder.fromJson(doc.data())).toList();
    });
  }

  Future<void> updateOrderStatus(String orderId, String newStatus) async {
    await _db.collection('orders').doc(orderId).update({'status': newStatus});
  }
}
