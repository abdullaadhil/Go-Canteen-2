// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppUser _$AppUserFromJson(Map<String, dynamic> json) => _AppUser(
  id: json['id'] as String,
  name: json['name'] as String,
  email: json['email'] as String,
  role: $enumDecode(_$UserRoleEnumMap, json['role']),
  walletBalance: (json['walletBalance'] as num?)?.toDouble() ?? 0.0,
  phone: json['phone'] as String?,
  profileImageUrl: json['profileImageUrl'] as String?,
);

Map<String, dynamic> _$AppUserToJson(_AppUser instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'email': instance.email,
  'role': _$UserRoleEnumMap[instance.role]!,
  'walletBalance': instance.walletBalance,
  'phone': instance.phone,
  'profileImageUrl': instance.profileImageUrl,
};

const _$UserRoleEnumMap = {
  UserRole.student: 'student',
  UserRole.staff: 'staff',
  UserRole.admin: 'admin',
};
