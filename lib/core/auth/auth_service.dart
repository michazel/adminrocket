import 'package:adminrocket/core/auth/token_manager.dart';
import 'package:adminrocket/core/injection/injection.dart';
import 'package:adminrocket/core/network/http_client.dart';
import 'package:adminrocket/view/blocs/appointment/appointment_bloc.dart';
import 'package:adminrocket/view/blocs/notification/notification_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_appauth/flutter_appauth.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'dart:convert';

final appAuth = getIt<FlutterAppAuth>();
final storage = getIt<FlutterSecureStorage>();

Future<Map<String, dynamic>?> auth() async {
  final httpClient = getIt<HttpClient>();
  String? firebaseToken;

  try {
    final AuthorizationTokenResponse result =
        await appAuth.authorizeAndExchangeCode(
      AuthorizationTokenRequest(
        'rocket_app', // Client ID
        'com.example.adminrocket:/oauthredirect', // Redirect URI
        discoveryUrl: 'https://coba-testing-app.my.id/realms/coba/.well-known/openid-configuration',
        scopes: ['openid', 'profile', 'email', 'offline_access'], // offline_access agar dapat refresh_token
        additionalParameters: {
          'kc_idp_hint': 'google',
        },
      ),
    );
    
    final idToken = result.idToken;
    final accessToken = result.accessToken;
    final refreshToken = result.refreshToken;

    final response = await httpClient.post(  
      Uri.parse('https://asia-southeast2-rocket-14b2c.cloudfunctions.net/exchangeKeycloakToken'),
      withAuth: false,
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'kc_token': accessToken
      }),
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = jsonDecode(response.body);
      firebaseToken = data['firebaseToken'];
    }

    await FirebaseAuth.instance.signInWithCustomToken(firebaseToken ?? '');

    // ✅ Simpan ke secure storage
    await storage.write(key: 'id_token', value: idToken);
    await storage.write(key: 'access_token', value: accessToken);
    await storage.write(key: 'refresh_token', value: refreshToken);

    if (idToken != null) {
      Map<String, dynamic> decoded = JwtDecoder.decode(idToken);

      return decoded;
    }
    return null;
  } catch (_) {
    return null;
  }
}

Future<void> logout() async {
  final httpClient = getIt<HttpClient>();
  final tokenManager = getIt<TokenManager>();
  final storage = getIt<FlutterSecureStorage>(); // karena kamu injeksikan juga
  const clientId = 'rocket_app';

  final refreshToken = await storage.read(key: 'refresh_token');
  if (refreshToken != null) {
    try {
      await httpClient.post(
        Uri.parse('https://coba-testing-app.my.id/realms/coba/protocol/openid-connect/revoke'),
        withAuth: false, // ❌ tidak pakai bearer token
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
          'Authorization': "Basic ${base64Encode(utf8.encode("$clientId:"))}",
        },
        body: {
          'token': refreshToken,
          'token_type_hint': 'refresh_token',
        },
      );
      print('✅ Refresh token berhasil direvoke di Keycloak');
    } catch (e) {
      print('⚠️ Error revoke token: $e');
    }
  }

  final appointmentBloc = getIt<AppointmentBloc>();
  final notificationBloc = getIt<NotificationBloc>();

  await Future.wait([
    appointmentBloc.close(),
    notificationBloc.close(),
  ]);
  
  await tokenManager.clearTokens();
  await getIt.reset();
  configureDependencies();
}