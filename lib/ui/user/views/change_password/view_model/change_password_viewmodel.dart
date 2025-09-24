import 'package:community_alarm/app/app.locator.dart';
import 'package:community_alarm/base/base.dart';
import 'package:community_alarm/ui/user/views/change_password/model/change_password_request.dart';
import 'package:community_alarm/ui/user/views/change_password/repository/change_password_repository_impl.dart';
import 'package:flutter/material.dart';
import 'package:retrofit/dio.dart';

/// ViewModel for the ChangePasswordView.
class ChangePasswordViewModel extends BaseAppViewModel {
  /// The repository implementation for the ChangePasswordView.
  final _changePasswordRepositoryImpl = locator<ChangePasswordRepositoryImpl>();

  /// Formkey for the change password form and its getter.
  final _formKey = GlobalKey<FormState>();
  get formKey => _formKey;

  /// Controllers for the current, new, and confirm new password fields and their getters.
  final _currentPasswordController = TextEditingController();
  get currentPasswordController => _currentPasswordController;
  final _newPasswordController = TextEditingController();
  get newPasswordController => _newPasswordController;
  final _reNewPasswordController = TextEditingController();
  get reNewPasswordController => _reNewPasswordController;

  /// Flags to control the visibility of the password fields.
  bool _isCurrentPasswordObscure = true;
  get isCurrentPasswordObscure => _isCurrentPasswordObscure;
  bool _isNewPasswordObscure = true;
  get isNewPasswordObscure => _isNewPasswordObscure;
  bool _isReNewPasswordObscure = true;
  get isReNewPasswordObscure => _isReNewPasswordObscure;

  /// Handles the submit button click.
  ///
  /// This method validates the passwords, sends a change password request, and shows a success or error dialog.
  void onSubmitButtonClicked() async {
    if (_formKey.currentState!.validate()) {
      if (_newPasswordController.text == _reNewPasswordController.text) {
        showBaseProgressDialog();
        final response = _changePasswordRepositoryImpl.requestChangePassword(
            ChangePasswordRequest(
                currentPassword: _currentPasswordController.text,
                newPassword: _newPasswordController.text,
                reNewPassword: _reNewPasswordController.text));
        dismissBaseProgressDialog();
        if (response is Success<HttpResponse, Exception>) {
          // On success
          showBaseSuccessDialog(
              message: "Your password has been successfully changed",
              title: "Success");
        } else if (response is Failure<HttpResponse, Exception>) {
          // On failure
          showBaseApiErrorDialog(message: "Change password failed");
        }
      } else {
        showBaseApiErrorDialog(
            title: "Error",
            message:
                "New password and Confirm new password must be same"); // Show error dialog
      }
    } else {
      return;
    }
  }

  /// Toggles the visibility of the current password field.
  void changeCurrentPasswordObscureness() {
    _isCurrentPasswordObscure = !_isCurrentPasswordObscure;
    notifyListeners(); // Notify listeners to update the UI
  }

  /// Toggles the visibility of the new password field.
  void changeNewPasswordObscureness() {
    _isNewPasswordObscure = !_isNewPasswordObscure;
    notifyListeners(); // Notify listeners to update the UI
  }

  /// Toggles the visibility of the confirm new password field.
  void changeReNewPasswordObscureness() {
    _isReNewPasswordObscure = !_isReNewPasswordObscure;
    notifyListeners(); // Notify listeners to update the UI
  }

  /// Disposes the text controllers when the ViewModel is disposed.
  @override
  void dispose() {
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _reNewPasswordController.dispose();
    super.dispose();
  }
}
