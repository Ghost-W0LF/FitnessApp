import 'package:community_alarm/app/app.locator.dart';
import 'package:community_alarm/app/app.router.dart';
import 'package:community_alarm/base/base.dart';
import 'package:community_alarm/ui/user/views/login/model/login_data.dart';
import 'package:community_alarm/ui/user/views/login/repository/login_repository_impl.dart';
import 'package:flutter/material.dart';

/// ViewModel for the LoginView.
///
/// This ViewModel extends the BaseAppViewModel and provides methods for handling the continue button click event and disposing of the email and password controllers.
class LoginViewModel extends BaseAppViewModel {
  /// The logger helper for this ViewModel.
  final _logger = LoggerHelper(className: "LoginViewModel");

  /// The repository implementation for the LoginView.
  final _repositoryImpl = locator<LoginRepositoryImpl>();

  /// The controller for the email text field and its getter.
  final _emailController = TextEditingController();
  get emailController => _emailController;

  /// The controller for the password text field and its getter.
  final _passwordController = TextEditingController();
  get passwordController => _passwordController;

  /// The form key for the login form and its getter.
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  get formKey => _formKey;

  /// Handles the click event on the continue button.
  ///
  /// This method shows a progress dialog, requests the login from the repository, and then dismisses the progress dialog.
  /// Also, saves the login response on successful api call.
  ///
  /// After login api success, save the login response in storage and
  /// set user details for revenue cat.
  onContinueButtonClick() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    showBaseProgressDialog();
    final result = await _repositoryImpl.requestLogin(
        username: _emailController.text, password: _passwordController.text);
    dismissBaseProgressDialog();
    if (result is Success<LoginData, Exception>) {
      _logger.debugLog(result.toString());
      await showBaseSuccessDialog(
          title: "Login Successful",
          message: "You have been successfully logged in");
      Go.router.clearStackAndShow(Routes.homeView);
    } else if (result is Failure<LoginData, Exception>) {
      _logger.errorLog("Unsuccessful Login");
      showBaseApiErrorDialog(
          title: "Login Failed", message: result.apiError!.message.toString());
    }
  }

  /// Disposing of the controllers.
  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
