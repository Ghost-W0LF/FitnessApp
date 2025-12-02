import 'package:community_alarm/base/widgets/buttons/primary_button.dart';
import 'package:community_alarm/base/widgets/input_field/base_text_field.dart';
import 'package:community_alarm/ui/common/ui_helpers.dart';
import 'package:community_alarm/ui/user/views/login/view_model/login_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stacked/stacked.dart';
import 'package:community_alarm/base/base.dart';
import 'package:community_alarm/ui/user/views/login/view_model/login_viewmodel.dart';
import 'package:community_alarm/ui/user/views/login/widgets/forgot_password_and_signup_button_widget.dart';

/// A widget that displays the login form.
///
/// The form includes fields for email and password, a "Continue" button, and a "Forgot Password" and "Sign Up" button.
class LoginFormWidget extends ViewModelWidget<LoginViewModel> {
  /// Creates a LoginFormWidget widget.
  const LoginFormWidget({Key? key}) : super(key: key, reactive: false);

  @override
  Widget build(BuildContext context, LoginViewModel viewModel) {
    return Form(
      key: viewModel.formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          UIHelper.verticalSpace(0.17.sh),
          verticalSpaceSmall,
          const Text(
            'Please enter your credentials to login',
            textAlign: TextAlign.left,
            style: TextStyle(fontSize: 16),
          ),
          verticalSpaceMedium,
          BaseTextField(
            labelText: "Email",
            controller: viewModel.emailController,
            keyboardType: TextInputType.emailAddress,
            validator: (value) => Validators.emailValidation(value: value),
          ),
          BaseTextField(
            labelText: "Password",
            controller: viewModel.passwordController,
            obscureText: true,
            validator: (value) =>
                Validators.minCount(minCount: 8, value: value),
          ),
          verticalSpaceMedium,
          _buildLoginButton(viewModel),
          const ForgotPasswordAndSignupButtonWidget(),
        ],
      ),
    );
  }

  /// Builds the "Continue" button.
  ///
  /// This method returns a PrimaryButton widget. When the button is pressed, the onContinueButtonClick method in the LoginViewModel is triggered.
  PrimaryButton _buildLoginButton(LoginViewModel viewModel) {
    return PrimaryButton(
      buttonText: 'Continue',
      onTap: () {
        viewModel.onContinueButtonClick();
      },
    );
  }
}
