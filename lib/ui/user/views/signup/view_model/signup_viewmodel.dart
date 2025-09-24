import 'package:community_alarm/app/app.locator.dart';
import 'package:community_alarm/base/base.dart';
import 'package:community_alarm/ui/user/views/signup/model/signup_data.dart';
import 'package:community_alarm/ui/user/views/signup/repository/signup_repository_impl.dart';
import 'package:flutter/material.dart';

/// ViewModel for the SignupView.
class SignupViewModel extends BaseAppViewModel {
  /// Logger to log debug messages.
  final _logger = LoggerHelper(className: "SignupViewModel");

  /// The repository implementation for the SignupView.
  final _signupRepositoryImpl = locator<SignupRepositoryImpl>();

  /// The form key for the signup form and its getter.
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  get formKey => _formKey;

  /// Controllers for the full name, email, and password fields.
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  get fullNameController => _fullNameController;
  get emailController => _emailController;
  get passwordController => _passwordController;

  /// Handles the signup button click.
  ///
  /// This method shows a progress dialog, sends a signup request, and then shows a success or error dialog based on the result.
  /// Also saves the response on successful api call.
  ///
  /// After signup api success, save the signup response in storage and
  /// set user details for revenue cat.
  void onSignupButtonClick() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    showBaseProgressDialog();
    final result = await _signupRepositoryImpl.requestSignup(
        fullName: _fullNameController.text,
        email: _emailController.text,
        password: _passwordController.text);
    dismissBaseProgressDialog();
    if (result is Success<SignupData, Exception>) {
      // On success

      _logger.debugLog(result.toString());
      await showBaseSuccessDialog(
          title: "Signup Successful",
          message: "You have been successfully signed in");
    } else if (result is Failure<SignupData, Exception>) {
      // On failure
      showBaseApiErrorDialog(
          title: "Signup Failed", message: result.apiError!.message.toString());
    }
  }

  /// Disposes the full name, email, and password controllers when the ViewModel is disposed.
  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
