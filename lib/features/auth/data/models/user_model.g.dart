// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserModel _$UserModelFromJson(Map<String, dynamic> json) => UserModel(
  id: json['id'] as String,
  name: json['name'] as String,
  email: json['email'] as String,
  phoneNumber: json['phone_number'] as String,
  avatarUrl: json['avatar_url'] as String?,
  trustScore: (json['trust_score'] as num?)?.toInt() ?? 0,
  totalReviews: (json['total_reviews'] as num?)?.toInt() ?? 0,
  totalLikesReceived: (json['total_likes_received'] as num?)?.toInt() ?? 0,
  expertRegions:
      (json['expert_regions'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  badges:
      (json['badges'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  favoriteRegions:
      (json['favorite_regions'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  lastActiveAt: _dateTimeFromJson(json['last_active_at']),
  role: json['role'] == null
      ? UserRole.user
      : _userRoleFromJson(json['role'] as String?),
  permissions:
      (json['permissions'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  isActive: json['is_active'] as bool? ?? true,
  isVerified: json['is_verified'] as bool? ?? false,
  notificationPreferences: NotificationPreferencesModel.fromJson(
    json['notification_preferences'] as Map<String, dynamic>,
  ),
  totalPlacesAdded: (json['total_places_added'] as num?)?.toInt() ?? 0,
  totalComments: (json['total_comments'] as num?)?.toInt() ?? 0,
  reportCount: (json['report_count'] as num?)?.toInt() ?? 0,
  strikeCount: (json['strike_count'] as num?)?.toInt() ?? 0,
  createdAt: _dateTimeFromJson(json['created_at']),
  updatedAt: _dateTimeFromJson(json['updated_at']),
);

Map<String, dynamic> _$UserModelToJson(UserModel instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'email': instance.email,
  'avatar_url': instance.avatarUrl,
  'trust_score': instance.trustScore,
  'total_reviews': instance.totalReviews,
  'total_likes_received': instance.totalLikesReceived,
  'expert_regions': instance.expertRegions,
  'badges': instance.badges,
  'favorite_regions': instance.favoriteRegions,
  'last_active_at': _dateTimeToJson(instance.lastActiveAt),
  'role': _userRoleToJson(instance.role),
  'permissions': instance.permissions,
  'is_active': instance.isActive,
  'is_verified': instance.isVerified,
  'notification_preferences': instance.notificationPreferences.toJson(),
  'total_places_added': instance.totalPlacesAdded,
  'total_comments': instance.totalComments,
  'report_count': instance.reportCount,
  'strike_count': instance.strikeCount,
  'created_at': _dateTimeToJson(instance.createdAt),
  'updated_at': _dateTimeToJson(instance.updatedAt),
};

NotificationPreferencesModel _$NotificationPreferencesModelFromJson(
  Map<String, dynamic> json,
) => NotificationPreferencesModel(
  newPlaces: json['new_places'] as bool? ?? true,
  likes: json['likes'] as bool? ?? true,
  comments: json['comments'] as bool? ?? true,
  adminAlerts: json['admin_alerts'] as bool? ?? false,
);

Map<String, dynamic> _$NotificationPreferencesModelToJson(
  NotificationPreferencesModel instance,
) => <String, dynamic>{
  'new_places': instance.newPlaces,
  'likes': instance.likes,
  'comments': instance.comments,
  'admin_alerts': instance.adminAlerts,
};
