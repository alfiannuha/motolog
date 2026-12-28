import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

class ApiException implements Exception {
  ApiException(
    this.message, {
    this.unauthorized = false,
    this.requiresConfirmation = false,
  });

  final String message;
  final bool unauthorized;
  final bool requiresConfirmation;

  @override
  String toString() => message;
}

class Api {
  Api();

  static const baseUrl = String.fromEnvironment(
    'MOTOLOG_API',
    defaultValue: 'https://motolog-sandy.vercel.app',
  );
  static const _storage = FlutterSecureStorage();
  static const _tokenKey = 'motolog_mobile_token';

  Future<String?> readToken() => _storage.read(key: _tokenKey);
  Future<void> saveToken(String token) =>
      _storage.write(key: _tokenKey, value: token);
  Future<void> clearToken() => _storage.delete(key: _tokenKey);

  Future<dynamic> call(
    String method, [
    Map<String, dynamic> params = const {},
  ]) async {
    final token = await readToken();
    late http.Response response;
    try {
      response = await http
          .post(
            Uri.parse('${baseUrl.replaceAll(RegExp(r'/$'), '')}/api/mobile'),
            headers: {
              'content-type': 'application/json',
              if (token != null) 'authorization': 'Bearer $token',
            },
            body: jsonEncode({'method': method, 'params': params}),
          )
          .timeout(const Duration(seconds: 25));
    } catch (_) {
      throw ApiException('Tidak bisa terhubung ke server. Periksa internet.');
    }

    Map<String, dynamic> body;
    try {
      body = jsonDecode(response.body) as Map<String, dynamic>;
    } catch (_) {
      throw ApiException('Respons server tidak valid (${response.statusCode}).');
    }
    if (body['ok'] == true) return body['data'];
    final message = body['error'] as String? ?? 'Terjadi kesalahan.';
    throw ApiException(
      message,
      unauthorized: response.statusCode == 401 && method != 'auth.login',
      requiresConfirmation: body['requiresConfirmation'] == true,
    );
  }
}

final api = Api();
