import 'dart:async';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/auth_models.dart';

class AuthService {
  static const String _userKey = 'user_data';
  static const String _isLoggedInKey = 'is_logged_in';

  final StreamController<AuthState> _authStateController =
      StreamController<AuthState>.broadcast();

  Stream<AuthState> get authStateChanges => _authStateController.stream;

  final List<Map<String, dynamic>> _mockUsers = <Map<String, dynamic>>[];

  Future<AuthResult> signIn(String email, String password) async {
    try {
      await Future.delayed(const Duration(seconds: 1));

      final userIndex = _mockUsers.indexWhere((u) => u['email'] == email);
      if (userIndex == -1) {
        return AuthResult.failure('Account not found');
      }

      final stored = _mockUsers[userIndex];
      if (stored['password'] != password) {
        return AuthResult.failure('Invalid credentials');
      }

      // build user
      final user = User(
        id: stored['id']!,
        fullName: stored['fullName']!,
        email: stored['email']!,
        phoneNumber: stored['phoneNumber']!,
        location: stored['location'],
        createdAt: DateTime.parse(stored['createdAt']!),
        lastLoginAt: DateTime.now(),
      );

      // Persist locally and update auth state
      await _saveUserData(user);
      _authStateController.add(AuthState.authenticated(user));

      return AuthResult.success(user);
    } catch (e) {
      return AuthResult.failure('Sign in failed');
    }
  }

  Future<void> signOut() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_userKey);
      await prefs.setBool(_isLoggedInKey, false);

      _authStateController.add(AuthState.unauthenticated());
    } catch (e) {
      // Handle error silently for sign out
    }
  }

  Future<bool> isAuthenticated() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getBool(_isLoggedInKey) ?? false;
    } catch (e) {
      return false;
    }
  }

  Future<User?> getCurrentUser() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userJson = prefs.getString(_userKey);

      if (userJson != null) {
        final userData = jsonDecode(userJson);
        return User.fromJson(userData);
      }

      return null;
    } catch (e) {
      return null;
    }
  }

  Future<AuthResult> resetPassword(String email) async {
    try {
      await Future.delayed(const Duration(seconds: 1));
      final userIndex = _mockUsers.indexWhere((u) => u['email'] == email);
      if (userIndex == -1) {
        return AuthResult.failure('No account found for that email');
      }

      // For demo, we don't actually send email. Return success.
      return AuthResult.success(
        User(
          id: _mockUsers[userIndex]['id']!,
          fullName: _mockUsers[userIndex]['fullName']!,
          email: _mockUsers[userIndex]['email']!,
          phoneNumber: _mockUsers[userIndex]['phoneNumber']!,
          location: _mockUsers[userIndex]['location'],
          createdAt: DateTime.parse(_mockUsers[userIndex]['createdAt']!),
          lastLoginAt: DateTime.parse(
            _mockUsers[userIndex]['lastLoginAt'] ??
                DateTime.now().toIso8601String(),
          ),
        ),
      );
    } catch (e) {
      return AuthResult.failure('Failed to reset password');
    }
  }

  Future<AuthResult> updateProfile({
    required String userId,
    required String fullName,
    required String email,
    required String phoneNumber,
    String? location,
  }) async {
    try {
      // Simulate network delay
      await Future.delayed(const Duration(seconds: 1));

      // Find user in mock database
      final userIndex = _mockUsers.indexWhere((user) => user['id'] == userId);

      if (userIndex == -1) {
        return AuthResult.failure('User not found');
      }

      // Check if new email already exists (if changed)
      final currentEmail = _mockUsers[userIndex]['email'];
      if (email != currentEmail) {
        final emailExists = _mockUsers.any(
          (user) => user['email'] == email && user['id'] != userId,
        );

        if (emailExists) {
          return AuthResult.failure('This email is already in use');
        }
      }

      // Update user in mock database
      _mockUsers[userIndex]['fullName'] = fullName;
      _mockUsers[userIndex]['email'] = email;
      _mockUsers[userIndex]['phoneNumber'] = phoneNumber;
      _mockUsers[userIndex]['location'] = location;

      // Get current user to preserve profile image
      final currentUser = await getCurrentUser();

      // Create updated user object
      final updatedUser = User(
        id: _mockUsers[userIndex]['id']!,
        fullName: fullName,
        email: email,
        phoneNumber: phoneNumber,
        location: location,
        createdAt: DateTime.parse(_mockUsers[userIndex]['createdAt']!),
        lastLoginAt: DateTime.now(),
        profileImageBytes:
            currentUser?.profileImageBytes, // Preserve profile image
      );

      // Save updated user data locally
      await _saveUserData(updatedUser);

      // Update auth state
      _authStateController.add(AuthState.authenticated(updatedUser));

      return AuthResult.success(updatedUser);
    } catch (e) {
      return AuthResult.failure('Failed to update profile. Please try again.');
    }
  }

  Future<AuthResult> changePassword({
    required String userId,
    required String currentPassword,
    required String newPassword,
  }) async {
    try {
      // Simulate network delay
      await Future.delayed(const Duration(seconds: 1));

      // Find user in mock database
      final userIndex = _mockUsers.indexWhere((user) => user['id'] == userId);

      if (userIndex == -1) {
        return AuthResult.failure('User not found');
      }

      // Verify current password
      if (_mockUsers[userIndex]['password'] != currentPassword) {
        return AuthResult.failure('Current password is incorrect');
      }

      // Update password in mock database
      _mockUsers[userIndex]['password'] = newPassword;

      // Create user object for success result
      final user = User(
        id: _mockUsers[userIndex]['id']!,
        fullName: _mockUsers[userIndex]['fullName']!,
        email: _mockUsers[userIndex]['email']!,
        phoneNumber: _mockUsers[userIndex]['phoneNumber']!,
        location: _mockUsers[userIndex]['location'],
        createdAt: DateTime.parse(_mockUsers[userIndex]['createdAt']!),
        lastLoginAt: DateTime.now(),
      );

      return AuthResult.success(user);
    } catch (e) {
      return AuthResult.failure('Failed to change password. Please try again.');
    }
  }

  Future<AuthResult> signUp(UserRegistration registration) async {
    try {
      await Future.delayed(const Duration(seconds: 1));

      final exists = _mockUsers.any((u) => u['email'] == registration.email);
      if (exists) return AuthResult.failure('This email is already in use');

      final id = DateTime.now().millisecondsSinceEpoch.toString();
      final now = DateTime.now().toIso8601String();

      final newUser = {
        'id': id,
        'fullName': registration.fullName,
        'email': registration.email,
        'phoneNumber': registration.phoneNumber,
        'password': registration.password,
        'createdAt': now,
        'lastLoginAt': now,
      };

      _mockUsers.add(newUser);

      final user = User(
        id: id,
        fullName: registration.fullName,
        email: registration.email,
        phoneNumber: registration.phoneNumber,
        location: null, // New users don't have location initially
        createdAt: DateTime.parse(now),
        lastLoginAt: DateTime.now(),
      );

      await _saveUserData(user);
      _authStateController.add(AuthState.authenticated(user));

      return AuthResult.success(user);
    } catch (e) {
      return AuthResult.failure('Sign up failed');
    }
  }

  Future<void> _saveUserData(User user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userKey, jsonEncode(user.toJson()));
    await prefs.setBool(_isLoggedInKey, true);
  }

  /// Persist updated profile image bytes for the given user id.
  /// Returns the updated User when successful, or null on failure.
  Future<User?> saveProfileImage(String userId, List<int> imageBytes) async {
    try {
      // Try to get the current stored user
      final prefs = await SharedPreferences.getInstance();
      final userJson = prefs.getString(_userKey);

      if (userJson == null) return null;

      final userData = jsonDecode(userJson) as Map<String, dynamic>;

      if (userData['id'] != userId) {
        // If stored user doesn't match, we still update the in-memory mock if present
        // but for demo return null to indicate failure to persist.
        return null;
      }

      // Store bytes as list of ints
      userData['profileImageBytes'] = List<int>.from(imageBytes);
      // Update lastLoginAt as a simple modification marker
      userData['lastLoginAt'] = DateTime.now().toIso8601String();

      await prefs.setString(_userKey, jsonEncode(userData));
      await prefs.setBool(_isLoggedInKey, true);

      // Build User object to return
      final updatedUser = User.fromJson(userData);

      // Update auth state stream so listeners see the change
      _authStateController.add(AuthState.authenticated(updatedUser));

      return updatedUser;
    } catch (e) {
      return null;
    }
  }

  /// Remove profile image for the given user id.
  /// Returns the updated User when successful, or null on failure.
  Future<User?> removeProfileImage(String userId) async {
    try {
      // Try to get the current stored user
      final prefs = await SharedPreferences.getInstance();
      final userJson = prefs.getString(_userKey);

      if (userJson == null) return null;

      final userData = jsonDecode(userJson) as Map<String, dynamic>;

      if (userData['id'] != userId) {
        return null;
      }

      // Remove profile image bytes
      userData.remove('profileImageBytes');
      // Update lastLoginAt as a simple modification marker
      userData['lastLoginAt'] = DateTime.now().toIso8601String();

      await prefs.setString(_userKey, jsonEncode(userData));
      await prefs.setBool(_isLoggedInKey, true);

      // Build User object to return
      final updatedUser = User.fromJson(userData);

      // Update auth state stream so listeners see the change
      _authStateController.add(AuthState.authenticated(updatedUser));

      return updatedUser;
    } catch (e) {
      return null;
    }
  }

  Future<void> checkAuthState() async {
    try {
      final isLoggedIn = await isAuthenticated();
      if (isLoggedIn) {
        final user = await getCurrentUser();
        if (user != null) {
          _authStateController.add(AuthState.authenticated(user));
          return;
        }
      }
      _authStateController.add(AuthState.unauthenticated());
    } catch (e) {
      _authStateController.add(AuthState.unauthenticated());
    }
  }

  void dispose() {
    _authStateController.close();
  }
}
