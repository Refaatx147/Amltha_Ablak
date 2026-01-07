// GENERATED: json_serializable UserModel mapping to UserEntity
import 'package:json_annotation/json_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../domain/entities/user_entity.dart';

part 'user_model.g.dart';

@JsonSerializable(explicitToJson: true)
class UserModel {
  final String id;
  final String name;
  final String email;
  final String phoneNumber;
  @JsonKey(name: 'avatar_url')
  final String? avatarUrl;

  @JsonKey(name: 'trust_score')
  final int trustScore;
  @JsonKey(name: 'total_reviews')
  final int totalReviews;
  @JsonKey(name: 'total_likes_received')
  final int totalLikesReceived;
  @JsonKey(name: 'expert_regions')
  final List<String> expertRegions;
  final List<String> badges;

  @JsonKey(name: 'favorite_regions')
  final List<String> favoriteRegions;

  @JsonKey(
    name: 'last_active_at',
    fromJson: _dateTimeFromJson,
    toJson: _dateTimeToJson,
  )
  final DateTime lastActiveAt;

  @JsonKey(
    name: 'role',
    fromJson: _userRoleFromJson,
    toJson: _userRoleToJson,
  )
  final UserRole role;
  final List<String> permissions;
  @JsonKey(name: 'is_active')
  final bool isActive;
  @JsonKey(name: 'is_verified')
  final bool isVerified;

  @JsonKey(name: 'notification_preferences')
  final NotificationPreferencesModel notificationPreferences;

  @JsonKey(name: 'total_places_added')
  final int totalPlacesAdded;
  @JsonKey(name: 'total_comments')
  final int totalComments;
  @JsonKey(name: 'report_count')
  final int reportCount;
  @JsonKey(name: 'strike_count')
  final int strikeCount;

  @JsonKey(
    name: 'created_at',
    fromJson: _dateTimeFromJson,
    toJson: _dateTimeToJson,
  )
  final DateTime createdAt;
  @JsonKey(
    name: 'updated_at',
    fromJson: _dateTimeFromJson,
    toJson: _dateTimeToJson,
  )
  final DateTime updatedAt;

  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phoneNumber,
    this.avatarUrl,
    this.trustScore = 0,
    this.totalReviews = 0,
    this.totalLikesReceived = 0,
    this.expertRegions = const [],
    this.badges = const [],
    this.favoriteRegions = const [],
    required this.lastActiveAt,
    this.role = UserRole.user,
    this.permissions = const [],
    this.isActive = true,
    this.isVerified = false,
    required this.notificationPreferences,
    this.totalPlacesAdded = 0,
    this.totalComments = 0,
    this.reportCount = 0,
    this.strikeCount = 0,
    required this.createdAt,
    required this.updatedAt,
  });

  // ───────────────────────── JSON ─────────────────────────

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
  Map<String, dynamic> toJson() => _$UserModelToJson(this);

  // ─────────────────────── copyWith ───────────────────────

  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    String? phoneNumber,
    String? avatarUrl,
    int? trustScore,
    int? totalReviews,
    int? totalLikesReceived,
    List<String>? expertRegions,
    List<String>? badges,
    List<String>? favoriteRegions,
    DateTime? lastActiveAt,
    UserRole? role,
    List<String>? permissions,
    bool? isActive,
    bool? isVerified,
    NotificationPreferencesModel? notificationPreferences,
    int? totalPlacesAdded,
    int? totalComments,
    int? reportCount,
    int? strikeCount,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      trustScore: trustScore ?? this.trustScore,
      totalReviews: totalReviews ?? this.totalReviews,
      totalLikesReceived: totalLikesReceived ?? this.totalLikesReceived,
      expertRegions: expertRegions ?? this.expertRegions,
      badges: badges ?? this.badges,
      favoriteRegions: favoriteRegions ?? this.favoriteRegions,
      lastActiveAt: lastActiveAt ?? this.lastActiveAt,
      role: role ?? this.role,
      permissions: permissions ?? this.permissions,
      isActive: isActive ?? this.isActive,
      isVerified: isVerified ?? this.isVerified,
      notificationPreferences:
          notificationPreferences ?? this.notificationPreferences,
      totalPlacesAdded: totalPlacesAdded ?? this.totalPlacesAdded,
      totalComments: totalComments ?? this.totalComments,
      reportCount: reportCount ?? this.reportCount,
      strikeCount: strikeCount ?? this.strikeCount,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  // ───────────────────── Entity Mapping ────────────────────

  factory UserModel.fromEntity(UserEntity e) => UserModel(
        id: e.id,
        name: e.name,
        email: e.email,
        phoneNumber: e.phoneNumber,
        avatarUrl: e.avatarUrl,
        // الباقي defaults أو قيم مبدئية لأن الـ Entity أخف
        trustScore: 0,
        totalReviews: 0,
        totalLikesReceived: 0,
        expertRegions: const [],
        badges: const [],
        favoriteRegions: const [],
        lastActiveAt: e.lastActiveAt,
        role: e.role,
        permissions: const [],
        isActive: e.isActive,
        isVerified: e.isVerified,
        notificationPreferences:
            NotificationPreferencesModel.fromModel(e.notificationPreferences),
        totalPlacesAdded: 0,
        totalComments: 0,
        reportCount: 0,
        strikeCount: 0,
        createdAt: e.createdAt,
        updatedAt: e.updatedAt,
      );

  UserEntity toEntity() => UserEntity(
        id: id,
        name: name,
        email: email,
        phoneNumber: phoneNumber,
        avatarUrl: avatarUrl,
        role: role,
        isActive: isActive,
        isVerified: isVerified,
        lastActiveAt: lastActiveAt,
        createdAt: createdAt,
        updatedAt: updatedAt,
        notificationPreferences: notificationPreferences.toModel(),
      );

  // ─────────────── Factory من Supabase User ───────────────

  factory UserModel.fromSupabaseUser(User user) {
    final meta = user.userMetadata ?? const {};

    return UserModel(
      id: user.id,
      name: (meta['name'] ?? '').toString(),
      email: user.email ?? '',
      phoneNumber: (meta['phone_number'] ?? '').toString(),
      avatarUrl: meta['avatar_url']?.toString(),

      trustScore: (meta['trust_score'] as num?)?.toInt() ?? 0,
      totalReviews: (meta['total_reviews'] as num?)?.toInt() ?? 0,
      totalLikesReceived:
          (meta['total_likes_received'] as num?)?.toInt() ?? 0,

      expertRegions: (meta['expert_regions'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          const [],
      badges: (meta['badges'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          const [],
      favoriteRegions: (meta['favorite_regions'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          const [],

      // last active من الميتاداتا لو موجود، غير كده default
      lastActiveAt:
          _dateTimeFromJson(meta['last_active_at'] ?? meta['lastActiveAt']),

      role: _userRoleFromJson(meta['role'] as String?),
      permissions: (meta['permissions'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          const [],
      isActive: meta['is_active'] as bool? ?? true,
      isVerified: meta['is_verified'] as bool? ?? false,

      notificationPreferences:
          meta['notification_preferences'] is Map<String, dynamic>
              ? NotificationPreferencesModel.fromJson(
                  meta['notification_preferences'] as Map<String, dynamic>,
                )
              : const NotificationPreferencesModel(),

      totalPlacesAdded:
          (meta['total_places_added'] as num?)?.toInt() ?? 0,
      totalComments: (meta['total_comments'] as num?)?.toInt() ?? 0,
      reportCount: (meta['report_count'] as num?)?.toInt() ?? 0,
      strikeCount: (meta['strike_count'] as num?)?.toInt() ?? 0,

      createdAt: _dateTimeFromJson(user.createdAt),
      updatedAt: _dateTimeFromJson(
        meta['updated_at'] ??
            meta['updatedAt'] ??
            user.updatedAt ??
            user.createdAt,
      ),
    );
  }
}

// ───────────── NotificationPreferencesModel ─────────────

@JsonSerializable()
class NotificationPreferencesModel {
  @JsonKey(name: 'new_places')
  final bool newPlaces;
  final bool likes;
  final bool comments;
  @JsonKey(name: 'admin_alerts')
  final bool adminAlerts;

  const NotificationPreferencesModel({
    this.newPlaces = true,
    this.likes = true,
    this.comments = true,
    this.adminAlerts = false,
  });

  factory NotificationPreferencesModel.fromJson(
          Map<String, dynamic> json) =>
      _$NotificationPreferencesModelFromJson(json);
  Map<String, dynamic> toJson() =>
      _$NotificationPreferencesModelToJson(this);

  factory NotificationPreferencesModel.fromModel(
          NotificationPreferencesModel m) =>
      NotificationPreferencesModel(
        newPlaces: m.newPlaces,
        likes: m.likes,
        comments: m.comments,
        adminAlerts: m.adminAlerts,
      );

  NotificationPreferencesModel toModel() => NotificationPreferencesModel(
        newPlaces: newPlaces,
        likes: likes,
        comments: comments,
        adminAlerts: adminAlerts,
      );
}

// ──────────────── Helpers ────────────────

DateTime _dateTimeFromJson(dynamic value) {
  if (value == null) return DateTime.fromMillisecondsSinceEpoch(0);
  if (value is DateTime) return value;
  if (value is String) {
    return DateTime.tryParse(value) ??
        DateTime.fromMillisecondsSinceEpoch(0);
  }
  if (value is int) return DateTime.fromMillisecondsSinceEpoch(value);
  return DateTime.fromMillisecondsSinceEpoch(0);
}

String _dateTimeToJson(DateTime dt) => dt.toIso8601String();

UserRole _userRoleFromJson(String? role) {
  if (role == null) return UserRole.user;
  switch (role.toLowerCase()) {
    case 'admin':
      return UserRole.admin;
    case 'moderator':
      return UserRole.moderator;
    default:
      return UserRole.user;
  }
}

String _userRoleToJson(UserRole role) {
  switch (role) {
    case UserRole.admin:
      return 'admin';
    case UserRole.moderator:
      return 'moderator';
    default:
      return 'user';
  }
}
