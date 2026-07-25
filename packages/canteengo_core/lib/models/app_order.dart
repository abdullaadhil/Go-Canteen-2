import 'package:freezed_annotation/freezed_annotation.dart';
import 'food_item.dart';

part 'app_order.freezed.dart';
part 'app_order.g.dart';

enum OrderStatus { received, accepted, preparing, ready, collected, cancelled }

@freezed
class OrderItem with _$OrderItem {
  const factory OrderItem({
    required FoodItem food,
    required int quantity,
    String? instructions,
  }) = _OrderItem;

  factory OrderItem.fromJson(Map<String, dynamic> json) => _$OrderItemFromJson(json);
}

@freezed
class AppOrder with _$AppOrder {
  const factory AppOrder({
    required String id,
    required String studentId,
    required String canteenId,
    required List<OrderItem> items,
    required double totalAmount,
    required OrderStatus status,
    required DateTime createdAt,
    required String qrCodeData,
    int? queueNumber,
    String? pickupSlot,
    DateTime? estimatedReadyTime,
  }) = _AppOrder;

  factory AppOrder.fromJson(Map<String, dynamic> json) => _$AppOrderFromJson(json);
}
