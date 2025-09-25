import 'package:community_alarm/app/app.locator.dart';
import 'package:community_alarm/app/app.router.dart';
import 'package:community_alarm/base/base.dart';
import 'package:community_alarm/ui/auth/repository/auth_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:stacked_services/stacked_services.dart';

/// ViewModel for the LoginView.
///
/// This ViewModel extends the BaseAppViewModel and provides methods for handling
/// login functionality with Firebase Authentication.
class LoginViewModel extends BaseAppViewModel {
  /// The logger helper for this ViewModel.
  final _logger = LoggerHelper(className: "LoginViewModel");

  /// The navigation service for navigation.
  final _navigationService = locator<NavigationService>();

  /// The dialog service for showing dialogs.
  final _dialogService = locator<DialogService>();

  /// The repository for authentication operations.
  final _authRepository = locator<AuthRepository>();

  /// The controller for the email text field and its getter.
  final _emailController = TextEditingController();
  get emailController => _emailController;

  /// The controller for the password text field and its getter.
  final _passwordController = TextEditingController();
  get passwordController => _passwordController;

  /// The form key for the login form and its getter.
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  get formKey => _formKey;

  /// Flag to track if password is visible or hidden.
  bool _isPasswordVisible = false;
  bool get isPasswordVisible => _isPasswordVisible;

  /// Toggle password visibility.
  void togglePasswordVisibility() {
    _isPasswordVisible = !_isPasswordVisible;
    notifyListeners();
  }

  /// Handles the click event on the login button.
  ///
  /// This method validates the form, shows a progress dialog, attempts to sign in
  /// with Firebase Auth, and handles the response.
  Future<void> onLoginButtonClick() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setBusy(true);

    try {
      final result = await _authRepository.signInWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );

      if (result != null) {
        _logger.debugLog("Login successful for user: ${result.uid}");

        // Navigate to dashboard after successful login
        _navigationService.replaceWithDashboardView();
      } else {
        _logger.errorLog("Login failed: No user returned");
        _showErrorDialog(
            "Login Failed", "Invalid email or password. Please try again.");
      }
    } on FirebaseAuthException catch (e) {
      _logger.errorLog("Firebase Auth Error: ${e.message}");
      _handleFirebaseAuthError(e);
    } catch (e) {
      _logger.errorLog("Unexpected error during login: $e");
      _showErrorDialog(
          "Login Failed", "An unexpected error occurred. Please try again.");
    } finally {
      setBusy(false);
    }
  }

  /// Handles Firebase Auth specific errors.
  void _handleFirebaseAuthError(FirebaseAuthException e) {
    String title = "Login Failed";
    String message;

    switch (e.code) {
      case 'user-not-found':
        message = "No user found with this email address.";
        break;
      case 'wrong-password':
        message = "Incorrect password. Please try again.";
        break;
      case 'invalid-email':
        message = "Invalid email address format.";
        break;
      case 'user-disabled':
        message = "This account has been disabled.";
        break;
      case 'too-many-requests':
        message = "Too many failed attempts. Please try again later.";
        break;
      case 'network-request-failed':
        message = "Network error. Please check your connection.";
        break;
      default:
        message = e.message ?? "An error occurred during login.";
    }

    _showErrorDialog(title, message);
  }

  /// Shows an error dialog with the given title and message.
  void _showErrorDialog(String title, String message) {
    _dialogService.showDialog(
      title: title,
      description: message,
      buttonTitle: 'OK',
    );
  }

  /// Navigates to the signup screen.
  void navigateToRegister() {
    _navigationService.navigateToSignupView();
  }

  /// Navigates to the forgot password screen.
  void navigateToForgotPassword() {
    _navigationService.navigateTo('/forgot-password');
  }

  /// Disposing of the controllers.
  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
