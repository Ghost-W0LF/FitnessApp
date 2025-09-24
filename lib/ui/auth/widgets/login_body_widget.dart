import 'package:community_alarm/base/utils/app_theme.dart';
import 'package:community_alarm/base/utils/ui_helper.dart';
import 'package:community_alarm/base/widgets/buttons/secondary_button.dart';
import 'package:community_alarm/ui/auth/viewmodel/login_viewmodel.dart';
import 'package:community_alarm/ui/auth/widgets/login_form_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stacked/stacked.dart';

/// A widget that provides the body of the login screen.
///
/// It contains a modern login form with email/password fields,
/// login button, and navigation options.
class LoginBodyWidget extends ViewModelWidget<LoginViewModel> {
  /// Creates a LoginBodyWidget widget.
  const LoginBodyWidget({super.key}) : super(reactive: false);

  @override
  Widget build(BuildContext context, LoginViewModel viewModel) {
    return SingleChildScrollView(
      child: Padding(
        padding: UIHelper.paddingHorizontal(spacing: Spacing.large),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: 0.05.sh), // Top spacing

            // App Logo/Title Section
            _buildHeaderSection(context),

            SizedBox(height: 0.05.sh), // Spacing between header and form

            // Login Form
            const LoginFormWidget(),

            SizedBox(height: 0.04.sh), // Spacing between form and buttons

            // Additional Options
            _buildAdditionalOptions(context, viewModel),

            SizedBox(height: 0.02.sh), // Bottom spacing
          ],
        ),
      ),
    );
  }

  /// Builds the header section with app title and subtitle.
  Widget _buildHeaderSection(BuildContext context) {
    return Column(
      children: [
        // App Icon/Logo placeholder
        Container(
          width: 80.w,
          height: 80.w,
          decoration: BoxDecoration(
            color: AppTheme.primaryColor(context),
            borderRadius: BorderRadius.circular(20.r),
            boxShadow: [
              BoxShadow(
                color: AppTheme.primaryColor(context).withOpacity(0.3),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Icon(
            Icons.security,
            size: 30.sp,
            color: Colors.white,
          ),
        ),

        SizedBox(height: 10.h),

        // App Title
        Text(
          'Community Alarm',
          style: AppTheme.titleLargeTextStyle(context)?.copyWith(
            fontSize: 28.sp,
            fontWeight: FontWeight.bold,
            color: AppTheme.primaryColor(context),
          ),
        ),

        SizedBox(height: 5.h),

        // Subtitle
        Text(
          'Stay connected with your community',
          style: AppTheme.bodyMediumTextStyle(context)?.copyWith(
            color: Colors.grey[600],
            fontSize: 16.sp,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  /// Builds additional options like register and forgot password.
  Widget _buildAdditionalOptions(
      BuildContext context, LoginViewModel viewModel) {
    return Column(
      children: [
        // Forgot Password
        TextButton(
          onPressed: viewModel.navigateToForgotPassword,
          child: Text(
            'Forgot Password?',
            style: AppTheme.bodyMediumTextStyle(context)?.copyWith(
              color: AppTheme.primaryColor(context),
              fontWeight: FontWeight.w500,
            ),
          ),
        ),

        SizedBox(height: 3.h),

        // Divider with "OR"
        Row(
          children: [
            Expanded(child: Divider(color: Colors.grey[300])),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Text(
                'OR',
                style: AppTheme.bodySmallTextStyle(context)?.copyWith(
                  color: Colors.grey[600],
                ),
              ),
            ),
            Expanded(child: Divider(color: Colors.grey[300])),
          ],
        ),

        SizedBox(height: 3.h),

        // Register Button
        SecondaryButton(
          buttonText: 'Create New Account',
          onTap: viewModel.navigateToRegister,
        ),
      ],
    );
  }
}
