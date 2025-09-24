import 'package:community_alarm/base/utils/app_theme.dart';
import 'package:community_alarm/base/utils/validators.dart';
import 'package:community_alarm/base/widgets/buttons/primary_button.dart';
import 'package:community_alarm/base/widgets/input_field/base_text_field.dart';
import 'package:community_alarm/ui/auth/viewmodel/signup_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stacked/stacked.dart';

/// A widget that provides the signup form with name, email, password and confirm password fields.
class SignupFormWidget extends ViewModelWidget<SignupViewModel> {
  /// Creates a SignupFormWidget widget.
  const SignupFormWidget({super.key}) : super(reactive: false);

  @override
  Widget build(BuildContext context, SignupViewModel viewModel) {
    return Form(
      key: viewModel.formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Name Field
          BaseTextField(
            controller: viewModel.nameController,
            titleText: 'Full Name',
            keyboardType: TextInputType.name,
            validator: (value) => Validators.notEmptyOrNull(value: value),
            prefixIcon: Icon(
              Icons.person_outline,
              color: AppTheme.primaryColor(context),
              size: 20.sp,
            ),
            fillColor: Colors.grey[50],
            textStyle: AppTheme.bodyMediumTextStyle(context)?.copyWith(
              color: Colors.black87,
            ),
            hintText: 'Enter your full name',
            labelText: 'Full Name',
          ),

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

          // Confirm Password Field
          BaseTextField(
            controller: viewModel.confirmPasswordController,
            titleText: 'Confirm Password',
            obscureText: !viewModel.isConfirmPasswordVisible,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return "Please confirm your password.";
              }
              if (value != viewModel.passwordController.text) {
                return "Passwords do not match.";
              }
              return null;
            },
            prefixIcon: Icon(
              Icons.lock_outline,
              color: AppTheme.primaryColor(context),
              size: 20.sp,
            ),
            suffixIcon: IconButton(
              icon: Icon(
                viewModel.isConfirmPasswordVisible
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                color: AppTheme.primaryColor(context),
                size: 20.sp,
              ),
              onPressed: viewModel.toggleConfirmPasswordVisibility,
            ),
            fillColor: Colors.grey[50],
            textStyle: AppTheme.bodyMediumTextStyle(context)?.copyWith(
              color: Colors.black87,
            ),
            hintText: 'Confirm your password',
            labelText: 'Confirm Password',
          ),

          SizedBox(height: 32.h),

          // Signup Button
          PrimaryButton(
            buttonText: 'Create Account',
            onTap: viewModel.onSignupButtonClick,
            isLoading: viewModel.isBusy,
            height: 50.h,
            buttonColor: AppTheme.primaryColor(context),
          ),
        ],
      ),
    );
  }
}
