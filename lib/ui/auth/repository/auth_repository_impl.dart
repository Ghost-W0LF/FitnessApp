import 'package:community_alarm/ui/auth/repository/auth_repository.dart';
import 'package:community_alarm/ui/auth/service/auth_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';

/// Implementation of AuthRepository using AuthService.
@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final AuthService _authService;

  AuthRepositoryImpl(this._authService);

  @override
  Future<User?> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    return await _authService.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  @override
  Future<User?> createUserWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    return await _authService.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  @override
  Future<void> updateDisplayName(String displayName) async {
    await _authService.updateDisplayName(displayName);
  }

  @override
  Future<bool> sendPasswordResetEmail({required String email}) async {
    return await _authService.sendPasswordResetEmail(email: email);
  }

  @override
  Future<void> signOut() async {
    await _authService.signOut();
  }

  @override
  User? getCurrentUser() {
    return _authService.getCurrentUser();
  }

  @override
  Stream<User?> get authStateChanges => _authService.authStateChanges;
}
