import 'package:community_alarm/base/utils/app_theme.dart';
import 'package:community_alarm/base/utils/validators.dart';
import 'package:community_alarm/base/widgets/buttons/primary_button.dart';
import 'package:community_alarm/base/widgets/input_field/base_text_field.dart';
import 'package:community_alarm/ui/auth/viewmodel/login_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stacked/stacked.dart';

/// A widget that provides the login form with email and password fields.
class LoginFormWidget extends ViewModelWidget<LoginViewModel> {
  /// Creates a LoginFormWidget widget.
  const LoginFormWidget({super.key}) : super(reactive: false);

  @override
  Widget build(BuildContext context, LoginViewModel viewModel) {
    return Form(
      key: viewModel.formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Email Field
          BaseTextField(
            controller: viewModel.emailController,
            titleText: 'Email',
            keyboardType: TextInputType.emailAddress,
            validator: Validators.emailValidator,
            prefixIcon: Icon(
              Icons.email_outlined,
              color: AppTheme.primaryColor(context),
              size: 20.sp,
            ),
            fillColor: Colors.grey[50],
            textStyle: AppTheme.bodyMediumTextStyle(context)?.copyWith(
              color: Colors.black87,
            ),
            hintText: 'Enter your email address',
            labelText: 'Email',
          ),

          // Password Field
          BaseTextField(
            controller: viewModel.passwordController,
            titleText: 'Password',
            obscureText: !viewModel.isPasswordVisible,
            validator: Validators.passwordValidator,
            prefixIcon: Icon(
              Icons.lock_outline,
              color: AppTheme.primaryColor(context),
              size: 20.sp,
            ),
            suffixIcon: IconButton(
              icon: Icon(
                viewModel.isPasswordVisible
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                color: AppTheme.primaryColor(context),
                size: 20.sp,
              ),
              onPressed: viewModel.togglePasswordVisibility,
            ),
            fillColor: Colors.grey[50],
            textStyle: AppTheme.bodyMediumTextStyle(context)?.copyWith(
              color: Colors.black87,
            ),
            hintText: 'Enter your password',
            labelText: 'Password',
          ),

          SizedBox(height: 32.h),

          // Login Button
          PrimaryButton(
            buttonText: 'Sign In',
            onTap: viewModel.onLoginButtonClick,
            isLoading: viewModel.isBusy,
            height: 50.h,
            buttonColor: AppTheme.primaryColor(context),
          ),
        ],
      ),
    );
  }
}
