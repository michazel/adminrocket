import 'package:adminrocket/core/injection/injection.dart';
import 'package:adminrocket/core/network/http_client.dart';
import 'dart:convert';

Future<void> notifyUser({
  required String userId,
  required String title,
  required String body
}) async {
  final parts = userId.split(':');
  if (parts.length < 2 || parts[1].isEmpty) {
    return; 
  }

  final httpClient = getIt<HttpClient>();
  final keycloakId = parts[1];

  await httpClient.post(
    Uri.parse('https://asia-southeast2-rocket-14b2c.cloudfunctions.net/sendNotificationForOneUser'),
    headers: {'Content-Type': 'application/json'},
    body: jsonEncode({
      'userId': userId,
      'keycloakId': keycloakId,
      'title': title,
      'body': body,
    }),
  );
}