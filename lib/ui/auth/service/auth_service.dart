import 'package:community_alarm/network/network.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';

/// Service for handling Firebase Authentication operations.
///
/// This service provides low-level Firebase Auth operations
/// that can be used by repositories.
@LazySingleton()
class AuthService {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  /// Signs in a user with email and password.
  ///
  /// Returns the [User] if successful, null otherwise.
  Future<User?> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final UserCredential userCredential = await _firebaseAuth
          .signInWithEmailAndPassword(email: email, password: password);
      return userCredential.user;
    } catch (e) {
      rethrow;
    }
  }

  /// Creates a new user account with email and password.
  ///
  /// Returns the [User] if successful, null otherwise.
  Future<User?> createUserWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final UserCredential userCredential = await _firebaseAuth
          .createUserWithEmailAndPassword(email: email, password: password);
      return userCredential.user;
    } catch (e) {
      if (kDebugMode) {
        print('AuthService: createUserWithEmailAndPassword: $e');
      }
      rethrow;
    }
  }

  /// Updates the display name of the current user.
  Future<void> updateDisplayName(String displayName) async {
    try {
      final user = _firebaseAuth.currentUser;
      if (user != null) {
        await user.updateDisplayName(displayName);
        await user.reload();
      }
    } catch (e) {
      rethrow;
    }
  }

  /// Sends a password reset email to the given email address.
  ///
  /// Returns true if successful, false otherwise.
  Future<bool> sendPasswordResetEmail({required String email}) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email);
      return true;
    } catch (e) {
      return false;
    }
  }

  /// Signs out the current user.
  Future<void> signOut() async {
    await _firebaseAuth.signOut();
  }

  /// Gets the current user.
  ///
  /// Returns the current [User] if signed in, null otherwise.
  User? getCurrentUser() {
    return _firebaseAuth.currentUser;
  }

  /// Stream of authentication state changes.
  Stream<User?> get authStateChanges => _firebaseAuth.authStateChanges();
}
