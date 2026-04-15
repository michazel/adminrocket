import 'package:adminrocket/core/injection/injection.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

class RoleManager {
  static final RoleManager _instance = RoleManager._internal();
  factory RoleManager() => _instance;
  RoleManager._internal();

  final storage = getIt<FlutterSecureStorage>();

  String? _role;
  String? get role => _role;

  Future<void> initRole() async {
    final token = await storage.read(key: 'access_token');
    if (token != null) {
      final decoded = JwtDecoder.decode(token);
      final roles = List<String>.from(decoded['realm_access']['roles']);
      if (roles.contains('owner')) {
        _role = 'owner';
      } else if (roles.contains('admin')) {
        _role = 'admin';
      } else {
        _role = 'user';
      }
    } else {
      _role = null;
    }
  }

  bool isAdmin() => _role == 'admin';
  bool isOwner() => _role == 'owner';
  bool isUser() => _role == 'user';
}
