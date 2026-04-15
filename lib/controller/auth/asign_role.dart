import 'dart:convert';
import 'package:adminrocket/core/injection/injection.dart';
import 'package:adminrocket/core/network/http_client.dart';

Future<void> manageRole(String keycloakId, String role, String mode) async {
  final httpClient = getIt<HttpClient>();

  await httpClient.post(
    Uri.parse('https://asia-southeast2-rocket-14b2c.cloudfunctions.net/manageRole'),
    headers: {'Content-Type': 'application/json'},
    body: jsonEncode({
      'userId': keycloakId,
      'roleName': role,
      'mode': mode
    }),
  );
}
