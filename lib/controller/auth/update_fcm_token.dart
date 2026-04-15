import 'package:adminrocket/core/injection/injection.dart';
import 'package:adminrocket/core/network/http_client.dart';
import 'dart:convert';

Future<void> updateFcmToken(String keycloakId, String fcmToken) async {
  final httpClient = getIt<HttpClient>();

  await httpClient.post(  
    Uri.parse('https://asia-southeast2-yourproject.cloudfunctions.net/setFcmToken'),
    withAuth: false,
    body: jsonEncode({
      'userId': keycloakId, 
      'fcmToken': fcmToken
    }),
  );
}
