import 'package:flutter/material.dart';
import 'package:community_alarm/base/base.dart';
import 'package:community_alarm/base/widgets/text/body_text.dart';

/// A widget that provides a row of buttons for "Forgot Password?" and "Sign Up".
///
/// It includes two buttons: "Forgot Password?" and "Sign Up".
/// Tapping on the "Forgot Password?" button will navigate the user to the ForgotPasswordView.
/// Tapping on the "Sign Up" button will navigate the user to the SignupView.
class ForgotPasswordAndSignupButtonWidget extends StatelessWidget {
  /// Creates a ForgotPasswordAndSighupButtonWidget widget.
  const ForgotPasswordAndSignupButtonWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        TextButton(
          onPressed: () {},
          child: BodyTextWidget(
            text: "Forgot Password?",
            color: AppTheme.primaryColorDark(context),
          ),
        ),
        TextButton(
          onPressed: () {},
          child: BodyTextWidget(
            text: "Sign Up",
            color: AppTheme.primaryColorDark(context),
          ),
        ),
      ],
    );
  }
}
