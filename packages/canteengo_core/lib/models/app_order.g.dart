// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_order.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OrderItem _$OrderItemFromJson(Map<String, dynamic> json) => _OrderItem(
  food: FoodItem.fromJson(json['food'] as Map<String, dynamic>),
  quantity: (json['quantity'] as num).toInt(),
  instructions: json['instructions'] as String?,
);

Map<String, dynamic> _$OrderItemToJson(_OrderItem instance) =>
    <String, dynamic>{
      'food': instance.food,
      'quantity': instance.quantity,
      'instructions': instance.instructions,
    };

_AppOrder _$AppOrderFromJson(Map<String, dynamic> json) => _AppOrder(
  id: json['id'] as String,
  studentId: json['studentId'] as String,
  canteenId: json['canteenId'] as String,
  items: (json['items'] as List<dynamic>)
      .map((e) => OrderItem.fromJson(e as Map<String, dynamic>))
      .toList(),
  totalAmount: (json['totalAmount'] as num).toDouble(),
  status: $enumDecode(_$OrderStatusEnumMap, json['status']),
  createdAt: DateTime.parse(json['createdAt'] as String),
  qrCodeData: json['qrCodeData'] as String,
  queueNumber: (json['queueNumber'] as num?)?.toInt(),
  pickupSlot: json['pickupSlot'] as String?,
  estimatedReadyTime: json['estimatedReadyTime'] == null
      ? null
      : DateTime.parse(json['estimatedReadyTime'] as String),
);

Map<String, dynamic> _$AppOrderToJson(_AppOrder instance) => <String, dynamic>{
  'id': instance.id,
  'studentId': instance.studentId,
  'canteenId': instance.canteenId,
  'items': instance.items,
  'totalAmount': instance.totalAmount,
  'status': _$OrderStatusEnumMap[instance.status]!,
  'createdAt': instance.createdAt.toIso8601String(),
  'qrCodeData': instance.qrCodeData,
  'queueNumber': instance.queueNumber,
  'pickupSlot': instance.pickupSlot,
  'estimatedReadyTime': instance.estimatedReadyTime?.toIso8601String(),
};

const _$OrderStatusEnumMap = {
  OrderStatus.received: 'received',
  OrderStatus.accepted: 'accepted',
  OrderStatus.preparing: 'preparing',
  OrderStatus.ready: 'ready',
  OrderStatus.collected: 'collected',
  OrderStatus.cancelled: 'cancelled',
};
