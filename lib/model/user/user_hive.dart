import 'package:hive/hive.dart';
import 'package:adminrocket/model/user/user.dart';

part 'user_hive.g.dart';

@HiveType(typeId: 0)
class UserHive extends HiveObject {
  @HiveField(0)
  String? id;

  @HiveField(1)
  String? keycloakId;

  @HiveField(2)
  String? name;

  @HiveField(3)
  String? phone;

  @HiveField(4)
  String? email;

  @HiveField(5)
  int? point;

  @HiveField(6)
  String? role;

  @HiveField(7)
  String? pictureUrl;

  @HiveField(8)
  DateTime? createdAt;

  @HiveField(9)
  DateTime? updatedAt;

  UserHive({
    required this.id,
    this.keycloakId,
    this.name,
    this.email,
    this.phone,
    this.point,
    this.role,
    this.pictureUrl,
    this.createdAt,
    this.updatedAt
  });

  /// 🔄 Mapper dari Freezed ke Hive
  factory UserHive.fromUser(User user) {
    return UserHive(
      id: user.id,
      keycloakId: user.keycloakId,
      name: user.name,
      email: user.email,
      phone: user.phone,
      point: user.point,
      role: user.role,
      pictureUrl: user.pictureUrl,
      createdAt: user.createdAt,
      updatedAt: user.updatedAt
    );
  }

  /// 🔄 Mapper dari Hive ke Freezed
  User toUser() {
    return User(
      id: id,
      keycloakId: keycloakId,
      name: name,
      email: email,
      phone: phone,
      point: point,
      role: role,
      pictureUrl: pictureUrl,
      createdAt: createdAt,
      updatedAt: updatedAt
    );
  }

  UserHive copyWith({
    String? id,
    String? keycloakId,
    String? name,
    String? phone,
    String? email,
    int? point,
    String? role,
    String? pictureUrl,
    DateTime? createdAt,
    DateTime? updatedAt
  }) {
    return UserHive(
      id: id ?? this.id,
      keycloakId: keycloakId ?? this.keycloakId,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      point: point ?? this.point,
      role: role ?? this.role,
      pictureUrl: pictureUrl ?? this.pictureUrl,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
