import 'package:flutter/foundation.dart';
import '../models/auth_models.dart';
import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();
  AuthState _authState = AuthState.initial();

  AuthState get authState => _authState;
  User? get currentUser => _authState.user;
  bool get isAuthenticated => _authState.status == AuthStatus.authenticated;
  bool get isLoading => _authState.status == AuthStatus.loading;

  AuthProvider() {
    _initializeAuth();
  }

  void _initializeAuth() {
    _authService.authStateChanges.listen((state) {
      _authState = state;
      notifyListeners();
    });

    // Start with unauthenticated state for demo
    _authState = AuthState.unauthenticated();

    // Check initial auth state after a brief delay
    Future.delayed(const Duration(milliseconds: 100), () {
      _authService.checkAuthState();
    });
  }

  Future<AuthResult> signIn(String email, String password) async {
    _setLoading();
    final result = await _authService.signIn(email, password);
    if (!result.success) {
      _setError(result.errorMessage ?? 'Sign in failed');
    }
    return result;
  }

  Future<AuthResult> signUp(UserRegistration registration) async {
    _setLoading();
    final result = await _authService.signUp(registration);
    if (!result.success) {
      _setError(result.errorMessage ?? 'Sign up failed');
    }
    return result;
  }

  Future<void> signOut() async {
    await _authService.signOut();
  }

  Future<AuthResult> resetPassword(String email) async {
    _setLoading();
    final result = await _authService.resetPassword(email);
    if (!result.success) {
      _setError(result.errorMessage ?? 'Reset failed');
    }
    return result;
  }

  Future<AuthResult> updateProfile({
    required String fullName,
    required String email,
    required String phoneNumber,
    String? location,
  }) async {
    if (currentUser == null) {
      return AuthResult.failure('No user logged in');
    }

    // Store user ID before setting loading state
    final userId = currentUser!.id;
    _setLoading();

    final result = await _authService.updateProfile(
      userId: userId,
      fullName: fullName,
      email: email,
      phoneNumber: phoneNumber,
      location: location,
    );

    if (!result.success) {
      _setError(result.errorMessage!);
    }

    return result;
  }

  Future<AuthResult> changePassword(
    String currentPassword,
    String newPassword,
  ) async {
    if (currentUser == null) {
      return AuthResult.failure('No user logged in');
    }

    // Store user ID before setting loading state
    final userId = currentUser!.id;
    _setLoading();

    final result = await _authService.changePassword(
      userId: userId,
      currentPassword: currentPassword,
      newPassword: newPassword,
    );

    if (!result.success) {
      _setError(result.errorMessage!);
    }

    return result;
  }

  // Updates the current user's profile image and persists it.
  Future<void> updateProfileImage(Uint8List imageBytes) async {
    if (currentUser == null) return;

    // Optimistically update in-memory user so UI updates fast
    final optimistic = currentUser!.copyWith(profileImageBytes: imageBytes);
    _authState = _authState.copyWith(user: optimistic);
    notifyListeners();

    // Persist via AuthService; if persistence succeeds use returned user
    try {
      final updated = await _authService.saveProfileImage(
        currentUser!.id,
        imageBytes.toList(),
      );
      if (updated != null) {
        _authState = _authState.copyWith(user: updated);
        notifyListeners();
      }
    } catch (e) {
      // ignore persistence errors for now; UI already updated optimistically
    }
  }

  // Removes the current user's profile image
  Future<void> removeProfileImage() async {
    if (currentUser == null) return;

    // Optimistically update in-memory user so UI updates fast
    final optimistic = currentUser!.copyWith(profileImageBytes: null);
    _authState = _authState.copyWith(user: optimistic);
    notifyListeners();

    // Persist via AuthService; if persistence succeeds use returned user
    try {
      final updated = await _authService.removeProfileImage(currentUser!.id);
      if (updated != null) {
        _authState = _authState.copyWith(user: updated);
        notifyListeners();
      }
    } catch (e) {
      // ignore persistence errors for now; UI already updated optimistically
    }
  }

  void clearError() {
    if (_authState.errorMessage != null) {
      _authState = _authState.copyWith(errorMessage: null);
      notifyListeners();
    }
  }

  void _setLoading() {
    // Preserve the current user when setting loading state
    _authState = _authState.copyWith(status: AuthStatus.loading);
    notifyListeners();
  }

  void _setError(String errorMessage) {
    _authState = AuthState.unauthenticated(errorMessage);
    notifyListeners();
  }

  @override
  void dispose() {
    _authService.dispose();
    super.dispose();
  }
}
