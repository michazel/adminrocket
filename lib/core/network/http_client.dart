import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:adminrocket/core/auth/token_manager.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class HttpClient {
  final TokenManager _tokenManager;

  HttpClient(this._tokenManager); 

  Future<http.Response> get(Uri url) async {
    final token = await _tokenManager.getValidAccessToken();

    final headers = {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };

    return await http.get(url, headers: headers);
  }

  Future<http.Response> post(
    Uri url, {
    Map<String, String>? headers,
    Object? body,
    Encoding? encoding,
    bool withAuth = true,
  }) async {
    final token = withAuth ? await _tokenManager.getValidAccessToken() : null;
    final mergedHeaders = {
      if (headers != null) ...headers,
      if (token != null && withAuth) 'Authorization': 'Bearer $token',
    };

    // Jika body berupa Map dan content-type JSON
    if (body is Map && (mergedHeaders['Content-Type'] == null ||
      mergedHeaders['Content-Type']!.contains('application/json'))) {
      return http.post(
        url,
        headers: {
          ...mergedHeaders,
          'Content-Type': 'application/json',
        },
        body: jsonEncode(body),
        encoding: encoding
      );
    }

    // Jika x-www-form-urlencoded
    return http.post(
      url, 
      headers: mergedHeaders, 
      body: body, 
      encoding: encoding
    );
  }

  Future<http.Response> put(Uri url, {Map<String, String>? headers, Object? body}) async {
    final token = await _tokenManager.getValidAccessToken();

    final mergedHeaders = {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
      if (headers != null) ...headers,
    };

    return await http.put(url, headers: mergedHeaders, body: body);
  }

  Future<http.Response> delete(Uri url, {Map<String, String>? headers}) async {
    final token = await _tokenManager.getValidAccessToken();

    final mergedHeaders = {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
      if (headers != null) ...headers,
    };

    return await http.delete(url, headers: mergedHeaders);
  }
}
