import 'package:adminrocket/core/injection/injection.dart';
import 'package:adminrocket/core/network/http_client.dart';
import 'dart:convert';

Future<void> notifyRole({
  required String role,
  required String title,
  required String body
}) async {
  final httpClient = getIt<HttpClient>();

  httpClient.post(
    Uri.parse('https://asia-southeast2-rocket-14b2c.cloudfunctions.net/sendNotificationByRole'),
    headers: {'Content-Type': 'application/json'},
    body: jsonEncode({
      'role': role,
      'title': title,
      'body': body,
    }),
  );
}