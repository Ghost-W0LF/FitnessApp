import 'package:community_alarm/app/app.locator.dart';
import 'package:community_alarm/app/app.router.dart';
import 'package:community_alarm/base/base.dart';
import 'package:community_alarm/base/utils/base_app_viewmodel.dart';
import 'package:community_alarm/ui/user/views/forgot_password/repository/forgot_password_repository_impl.dart';
import 'package:flutter/material.dart';
import 'package:retrofit/dio.dart';

/// ViewModel for the ForgotPasswordView.
class ForgotPasswordViewModel extends BaseAppViewModel {
  /// The repository implementation for the ForgotPasswordView.
  final _forgotPasswordRepositoryImpl = locator<ForgotPasswordRepositoryImpl>();

  /// Controller for the email field.
  final _emailController = TextEditingController();
  get emailController => _emailController;

  /// The form key for the forgot password form and its getter.
  final _formKey = GlobalKey<FormState>();
  get formKey => _formKey;

  /// Handles the submit button click.
  ///
  /// This method sends a forgot password request and logs the result.
  void onSubmitButtonClicked() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    showBaseProgressDialog();
    final result = await _forgotPasswordRepositoryImpl.requestForgotPassword(
        email: _emailController.text);
    dismissBaseProgressDialog();
    if (result is Success<HttpResponse, Exception>) {
      await showBaseSuccessDialog(
          message: "An email has been successfully sent to your email address",
          title: "Success");
      Go.router.clearStackAndShow(Routes.homeView);
    } else if (result is Failure<HttpResponse, Exception>) {
      await showBaseApiErrorDialog(
          message:
              result.apiError?.message ?? "Some error occured."); // Log failure
    }
  }

  /// Disposes the email controller when the ViewModel is disposed.
  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }
}
