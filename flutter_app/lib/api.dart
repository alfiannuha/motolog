import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

class ApiException implements Exception {
  ApiException(
    this.message, {
    this.unauthorized = false,
    this.requiresConfirmation = false,
    this.transient = false,
  });

  final String message;
  final bool unauthorized;
  final bool requiresConfirmation;
  final bool transient;

  @override
  String toString() => message;
}

class Api {
  Api({http.Client? client, Future<String?> Function()? readToken})
    : _client = client ?? http.Client(),
      _readToken = readToken ?? _defaultReadToken;

  final http.Client _client;
  final Future<String?> Function() _readToken;

  static Future<String?> _defaultReadToken() => _storage.read(key: _tokenKey);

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
    final token = await _readToken();
    late http.Response response;
    try {
      response = await _client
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
      throw ApiException(
        'Tidak bisa terhubung ke server. Periksa internet.',
        transient: true,
      );
    }

    Map<String, dynamic> body;
    try {
      body = jsonDecode(response.body) as Map<String, dynamic>;
    } catch (_) {
      throw ApiException(
        'Respons server tidak valid (${response.statusCode}).',
        transient: true,
      );
    }
    if (body['ok'] == true) return body['data'];
    final message = body['error'] as String? ?? 'Terjadi kesalahan.';
    throw ApiException(
      message,
      unauthorized: response.statusCode == 401 && method != 'auth.login',
      requiresConfirmation: body['requiresConfirmation'] == true,
    );
  }

  /// Unauthenticated GET for public share links.
  Future<dynamic> getPublic(String path) async {
    late http.Response response;
    try {
      response = await _client
          .get(
            Uri.parse('${baseUrl.replaceAll(RegExp(r'/$'), '')}$path'),
            headers: {'accept': 'application/json'},
          )
          .timeout(const Duration(seconds: 25));
    } catch (_) {
      throw ApiException(
        'Tidak bisa terhubung ke server. Periksa internet.',
        transient: true,
      );
    }
    Map<String, dynamic> body;
    try {
      body = jsonDecode(response.body) as Map<String, dynamic>;
    } catch (_) {
      throw ApiException(
        'Respons server tidak valid (${response.statusCode}).',
        transient: true,
      );
    }
    if (body['ok'] == true) return body['data'];
    final code = body['error'] as String? ?? '';
    final message = switch (code) {
      'revoked' => 'Tautan sudah dicabut.',
      'expired' => 'Tautan sudah kedaluwarsa.',
      'not_found' ||
      'private' => 'Tautan tidak ditemukan atau bersifat privat.',
      _ => 'Tautan tidak bisa dimuat.',
    };
    throw ApiException(message);
  }
}
