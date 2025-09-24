import 'package:firebase_auth/firebase_auth.dart';

/// Abstract repository for authentication operations.
///
/// This repository handles all Firebase Authentication operations
/// including sign in, sign up, password reset, etc.
abstract class AuthRepository {
  /// Signs in a user with email and password.
  ///
  /// Returns the [User] if successful, null otherwise.
  Future<User?> signInWithEmailAndPassword({
    required String email,
    required String password,
  });

  /// Creates a new user account with email and password.
  ///
  /// Returns the [User] if successful, null otherwise.
  Future<User?> createUserWithEmailAndPassword({
    required String email,
    required String password,
  });

  /// Updates the display name of the current user.
  Future<void> updateDisplayName(String displayName);

  /// Sends a password reset email to the given email address.
  ///
  /// Returns true if successful, false otherwise.
  Future<bool> sendPasswordResetEmail({required String email});

  /// Signs out the current user.
  Future<void> signOut();

  /// Gets the current user.
  ///
  /// Returns the current [User] if signed in, null otherwise.
  User? getCurrentUser();

  /// Stream of authentication state changes.
  Stream<User?> get authStateChanges;
}
