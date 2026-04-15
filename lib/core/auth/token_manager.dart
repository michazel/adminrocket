import 'dart:convert';

import 'package:adminrocket/core/injection/injection.dart';
import 'package:adminrocket/core/network/http_client.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_appauth/flutter_appauth.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

@lazySingleton
class TokenManager {
  final FlutterSecureStorage _storage;
  final FlutterAppAuth _appAuth;

  TokenManager(this._storage, this._appAuth);

  final String clientId = 'rocket_app';
  final String redirectUri = 'com.example.adminrocket:/oauthredirect';
  final String discoveryUrl =
      'https://coba-testing-app.my.id/realms/coba/.well-known/openid-configuration';

  Future<String?> getValidAccessToken() async {
    final httpClient = getIt<HttpClient>();
    final accessToken = await _storage.read(key: 'access_token');
    final refreshToken = await _storage.read(key: 'refresh_token');

    // Token valid
    if (accessToken != null && !JwtDecoder.isExpired(accessToken)) {
      return accessToken;
    }

    // Token expired → refresh
    if (refreshToken == null) return null;

    try {
      final response = await _appAuth.token(TokenRequest(
        clientId,
        redirectUri,
        refreshToken: refreshToken,
        discoveryUrl: discoveryUrl,
      ));

      if (response.accessToken == null) {
        return null;
      }

      final newAccessToken = response.accessToken;
      final newRefreshToken = response.refreshToken;

      await _storage.write(key: 'access_token', value: newAccessToken);
      if (newRefreshToken != null) {
        await _storage.write(key: 'refresh_token', value: newRefreshToken);
      }

      // Exchange Firebase custom token
      final firebaseTokenResponse = await httpClient.post(
        Uri.parse('https://asia-southeast2-rocket-14b2c.cloudfunctions.net/exchangeKeycloakToken'),
        withAuth: false,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'kc_token': newAccessToken}),
      );

      if (firebaseTokenResponse.statusCode != 200) return newAccessToken;

      final tokenJson = jsonDecode(firebaseTokenResponse.body);
      final firebaseCustomToken = tokenJson['firebaseToken'];

      if (firebaseCustomToken != null) {
        await FirebaseAuth.instance.signInWithCustomToken(firebaseCustomToken);
      }

      return newAccessToken;

    } catch (e) {
      print('Refresh token error: $e');
      return null;
    }
  }


  Future<void> clearTokens() async {
    await _storage.delete(key: 'id_token');
    await _storage.delete(key: 'access_token');
    await _storage.delete(key: 'refresh_token');
  }
}