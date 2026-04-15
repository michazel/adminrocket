import 'package:freezed_annotation/freezed_annotation.dart';

part 'user.freezed.dart';
part 'user.g.dart';

@freezed
class User with _$User {
  const factory User({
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
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}