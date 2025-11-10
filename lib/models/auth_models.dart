// Authentication Models for Brita Farm Management App

import 'dart:typed_data';

enum AuthStatus { initial, loading, authenticated, unauthenticated }

class User {
  final String id;
  final String fullName;
  final String email;
  final String phoneNumber;
  final String? location;
  final DateTime createdAt;
  final DateTime lastLoginAt;
  final Uint8List? profileImageBytes;

  User({
    required this.id,
    required this.fullName,
    required this.email,
    required this.phoneNumber,
    this.location,
    required this.createdAt,
    required this.lastLoginAt,
    this.profileImageBytes,
  });

  // Helper methods
  String get initials =>
      fullName.split(' ').map((n) => n[0]).take(2).join().toUpperCase();
  String get displayName => fullName;
  String get formattedJoinDate => 'Member since ${createdAt.year}';

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      fullName: json['fullName'],
      email: json['email'],
      phoneNumber: json['phoneNumber'],
      location: json['location'],
      createdAt: DateTime.parse(json['createdAt']),
      lastLoginAt: DateTime.parse(json['lastLoginAt']),
      profileImageBytes: json['profileImageBytes'] != null
          ? Uint8List.fromList(List<int>.from(json['profileImageBytes']))
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'fullName': fullName,
      'email': email,
      'phoneNumber': phoneNumber,
      'location': location,
      'createdAt': createdAt.toIso8601String(),
      'lastLoginAt': lastLoginAt.toIso8601String(),
      'profileImageBytes': profileImageBytes?.toList(),
    };
  }

  User copyWith({
    String? id,
    String? fullName,
    String? email,
    String? phoneNumber,
    String? location,
    DateTime? createdAt,
    DateTime? lastLoginAt,
    Uint8List? profileImageBytes,
  }) {
    return User(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      location: location ?? this.location,
      createdAt: createdAt ?? this.createdAt,
      lastLoginAt: lastLoginAt ?? this.lastLoginAt,
      profileImageBytes: profileImageBytes ?? this.profileImageBytes,
    );
  }
}

class UserRegistration {
  final String fullName;
  final String email;
  final String phoneNumber;
  final String password;

  UserRegistration({
    required this.fullName,
    required this.email,
    required this.phoneNumber,
    required this.password,
  });

  Map<String, dynamic> toJson() {
    return {
      'fullName': fullName,
      'email': email,
      'phoneNumber': phoneNumber,
      'password': password,
    };
  }
}

class AuthResult {
  final bool success;
  final String? errorMessage;
  final User? user;

  AuthResult({required this.success, this.errorMessage, this.user});

  factory AuthResult.success(User user) {
    return AuthResult(success: true, user: user);
  }

  factory AuthResult.failure(String errorMessage) {
    return AuthResult(success: false, errorMessage: errorMessage);
  }
}

class AuthState {
  final AuthStatus status;
  final User? user;
  final String? errorMessage;

  AuthState({required this.status, this.user, this.errorMessage});

  AuthState copyWith({AuthStatus? status, User? user, String? errorMessage}) {
    return AuthState(
      status: status ?? this.status,
      user: user ?? this.user,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  factory AuthState.initial() {
    return AuthState(status: AuthStatus.initial);
  }

  factory AuthState.loading() {
    return AuthState(status: AuthStatus.loading);
  }

  factory AuthState.authenticated(User user) {
    return AuthState(status: AuthStatus.authenticated, user: user);
  }

  factory AuthState.unauthenticated([String? errorMessage]) {
    return AuthState(
      status: AuthStatus.unauthenticated,
      errorMessage: errorMessage,
    );
  }
}
