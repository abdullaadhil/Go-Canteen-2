import 'package:freezed_annotation/freezed_annotation.dart';

part 'food_item.freezed.dart';
part 'food_item.g.dart';

@freezed
class FoodItem with _$FoodItem {
  const factory FoodItem({
    required String id,
    required String name,
    required String description,
    required double price,
    required String imageUrl,
    required String category,
    @Default(true) bool isAvailable,
    @Default(true) bool isVeg,
    @Default(false) bool isSpicy,
    required int prepTimeMinutes,
  }) = _FoodItem;

  factory FoodItem.fromJson(Map<String, dynamic> json) => _$FoodItemFromJson(json);
}
