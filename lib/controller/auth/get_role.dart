import 'package:adminrocket/core/injection/injection.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

final storage = getIt<FlutterSecureStorage>();

Future<List<String>> getRoles() async {
  final token = await storage.read(key: 'access_token');
  if (token == null) return [];

  final decodedToken = JwtDecoder.decode(token);
  final roles = decodedToken['realm_access']?['roles'] ?? [];
  return List<String>.from(roles);
}