// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'food_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FoodItem _$FoodItemFromJson(Map<String, dynamic> json) => _FoodItem(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String,
  price: (json['price'] as num).toDouble(),
  imageUrl: json['imageUrl'] as String,
  category: json['category'] as String,
  isAvailable: json['isAvailable'] as bool? ?? true,
  isVeg: json['isVeg'] as bool? ?? true,
  isSpicy: json['isSpicy'] as bool? ?? false,
  prepTimeMinutes: (json['prepTimeMinutes'] as num).toInt(),
);

Map<String, dynamic> _$FoodItemToJson(_FoodItem instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'price': instance.price,
  'imageUrl': instance.imageUrl,
  'category': instance.category,
  'isAvailable': instance.isAvailable,
  'isVeg': instance.isVeg,
  'isSpicy': instance.isSpicy,
  'prepTimeMinutes': instance.prepTimeMinutes,
};
