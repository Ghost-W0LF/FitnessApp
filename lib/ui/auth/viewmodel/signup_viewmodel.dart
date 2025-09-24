import 'package:community_alarm/app/app.locator.dart';
import 'package:community_alarm/app/app.router.dart';
import 'package:community_alarm/base/base.dart';
import 'package:community_alarm/ui/auth/repository/auth_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:stacked_services/stacked_services.dart';

/// ViewModel for the SignupView.
///
/// This ViewModel extends the BaseAppViewModel and provides methods for handling
/// signup functionality with Firebase Authentication.
class SignupViewModel extends BaseAppViewModel {
  /// The logger helper for this ViewModel.
  final _logger = LoggerHelper(className: "SignupViewModel");

  /// The navigation service for navigation.
  final _navigationService = locator<NavigationService>();

  /// The dialog service for showing dialogs.
  final _dialogService = locator<DialogService>();

  /// The repository for authentication operations.
  final _authRepository = locator<AuthRepository>();

  /// The controller for the name text field and its getter.
  final _nameController = TextEditingController();
  get nameController => _nameController;

  /// The controller for the email text field and its getter.
  final _emailController = TextEditingController();
  get emailController => _emailController;

  /// The controller for the password text field and its getter.
  final _passwordController = TextEditingController();
  get passwordController => _passwordController;

  /// The controller for the confirm password text field and its getter.
  final _confirmPasswordController = TextEditingController();
  get confirmPasswordController => _confirmPasswordController;

  /// The form key for the signup form and its getter.
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  get formKey => _formKey;

  /// Flag to track if password is visible or hidden.
  bool _isPasswordVisible = false;
  bool get isPasswordVisible => _isPasswordVisible;

  /// Flag to track if confirm password is visible or hidden.
  bool _isConfirmPasswordVisible = false;
  bool get isConfirmPasswordVisible => _isConfirmPasswordVisible;

  /// Toggle password visibility.
  void togglePasswordVisibility() {
    _isPasswordVisible = !_isPasswordVisible;
    notifyListeners();
  }

  /// Toggle confirm password visibility.
  void toggleConfirmPasswordVisibility() {
    _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
    notifyListeners();
  }

  /// Handles the click event on the signup button.
  ///
  /// This method validates the form, shows a progress dialog, attempts to create
  /// a new user with Firebase Auth, updates the display name, and handles the response.
  Future<void> onSignupButtonClick() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    // Check if passwords match
    if (_passwordController.text != _confirmPasswordController.text) {
      _showErrorDialog("Signup Failed", "Passwords do not match.");
      return;
    }

    setBusy(true);

    try {
      final result = await _authRepository.createUserWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );

      if (result != null) {
        // Update display name
        await _authRepository.updateDisplayName(_nameController.text.trim());

        _logger.debugLog("Signup successful for user: ${result.uid}");

        // Show success dialog
        await _dialogService.showDialog(
          title: "Signup Successful",
          description: "Your account has been created successfully!",
          buttonTitle: 'OK',
        );

        // Navigate to dashboard after successful signup
        _navigationService.replaceWithDashboardView();
      } else {
        _logger.errorLog("Signup failed: No user returned");
        _showErrorDialog(
            "Signup Failed", "Failed to create account. Please try again.");
      }
    } on FirebaseAuthException catch (e) {
      _logger.errorLog("Firebase Auth Error: ${e.message}");
      _handleFirebaseAuthError(e);
    } catch (e) {
      _logger.errorLog("Unexpected error during signup: $e");
      _showErrorDialog(
          "Signup Failed", "An unexpected error occurred. Please try again.");
    } finally {
      setBusy(false);
    }
  }

  /// Handles Firebase Auth specific errors.
  void _handleFirebaseAuthError(FirebaseAuthException e) {
    String title = "Signup Failed";
    String message;

    switch (e.code) {
      case 'email-already-in-use':
        message = "An account already exists with this email address.";
        break;
      case 'invalid-email':
        message = "Invalid email address format.";
        break;
      case 'weak-password':
        message = "Password is too weak. Please choose a stronger password.";
        break;
      case 'operation-not-allowed':
        message = "Email/password accounts are not enabled.";
        break;
      case 'network-request-failed':
        message = "Network error. Please check your connection.";
        break;
      default:
        message = e.message ?? "An error occurred during signup.";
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

  /// Navigates back to the login screen.
  void navigateToLogin() {
    _navigationService.back();
  }

  /// Disposing of the controllers.
  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }
}
