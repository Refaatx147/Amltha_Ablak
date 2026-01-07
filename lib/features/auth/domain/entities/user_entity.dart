// features/auth/domain/entities/user_entity.dart

import 'package:amltha_ablak/features/auth/data/models/user_model.dart';
import 'package:equatable/equatable.dart';



enum UserRole {
  user,
  admin,
  moderator,
}
class UserEntity extends Equatable {
  final String id;
  final String name;
  final String email;
  final String phoneNumber;
  final String? avatarUrl;

  final UserRole role;
  final bool isActive;
  final bool isVerified;

  final DateTime lastActiveAt;
  final DateTime createdAt;
  final DateTime updatedAt;

  final NotificationPreferencesModel notificationPreferences;

  const UserEntity({
    required this.id,
    required this.name,
    required this.email,
    required this.phoneNumber,
    this.avatarUrl,
    this.role = UserRole.user,
    this.isActive = true,
    this.isVerified = false,
    required this.lastActiveAt,
    required this.createdAt,
    required this.updatedAt,
    required this.notificationPreferences,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        email,
        avatarUrl,
        role,
        isActive,
        isVerified,
        lastActiveAt,
        createdAt,
        updatedAt,
        notificationPreferences,
      ];
}
