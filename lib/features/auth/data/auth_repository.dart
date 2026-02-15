import 'dart:convert';

import 'package:flutter/foundation.dart';

import '../../../core/di/injection.dart';
import '../../../core/services/network_service.dart';

class AuthRepository {
  AuthRepository({NetworkService? networkService})
    : _networkService = networkService ?? getIt<NetworkService>();

  final NetworkService _networkService;

  Future<LoginResponse?> login(Map<String, dynamic> body) async {
    try {
      final raw = await _networkService.post('/login', body: body);
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) {
        return LoginResponse.fromJson(decoded);
      }
      return null;
    } catch (e) {
      if (kDebugMode) {
        // ignore: avoid_print
        print('AuthRepository.login error: $e');
      }
      rethrow;
    }
  }

  Future<Map<String, dynamic>?> register(Map<String, dynamic> body) async {
    final raw = await _networkService.post('/register', body: body);
    final decoded = jsonDecode(raw);
    return decoded is Map<String, dynamic> ? decoded : null;
  }

  Future<Map<String, dynamic>?> forgotPassword(
    Map<String, dynamic> body,
  ) async {
    final raw = await _networkService.post('/forgot-password', body: body);
    final decoded = jsonDecode(raw);
    return decoded is Map<String, dynamic> ? decoded : null;
  }
}

class LoginResponse {
  LoginResponse({this.success, this.message, this.data});

  final bool? success;
  final String? message;
  final LoginData? data;

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    final dataJson = json['data'];
    return LoginResponse(
      success: json['success'] == true,
      message: json['message']?.toString(),
      data: dataJson is Map<String, dynamic>
          ? LoginData.fromJson(dataJson)
          : null,
    );
  }
}

class LoginData {
  LoginData({this.accessToken, this.user});

  final String? accessToken;
  final AuthUser? user;

  factory LoginData.fromJson(Map<String, dynamic> json) {
    final userJson = json['user'];

    return LoginData(
      accessToken: (json['access_token'] ?? json['accessToken'])?.toString(),
      user: userJson is Map<String, dynamic>
          ? AuthUser.fromJson(userJson)
          : null,
    );
  }
}

class AuthUser {
  AuthUser({this.id, this.name, this.email});

  final dynamic id;
  final String? name;
  final String? email;

  factory AuthUser.fromJson(Map<String, dynamic> json) {
    return AuthUser(
      id: json['id'],
      name: json['name']?.toString(),
      email: json['email']?.toString(),
    );
  }
}
