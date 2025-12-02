import 'package:community_alarm/base/widgets/appbar/base_appbar.dart';
import 'package:flutter/material.dart';
import 'package:community_alarm/base/base.dart';
import 'package:community_alarm/ui/user/views/signup/view_model/signup_viewmodel.dart';
import 'package:community_alarm/ui/user/views/signup/widgets/signup_body_widget.dart';

/// Signup view of the app.
///
/// It includes a scaffold with a background color and the body of the signup view.
/// The body of the signup view is provided by the SignupBodyWidget.
class SignupView extends BaseStackedView<SignupViewModel> {
  /// Creates a SignupView widget.
  const SignupView({Key? key}) : super(key: key);

  @override
  Widget builder(
    BuildContext context,
    SignupViewModel viewModel,
    Widget? child,
  ) {
    return const Scaffold(
      appBar: BaseAppBar(title: "Sign Up"),
      body: SignupBodyWidget(),
    );
  }

  @override
  SignupViewModel viewModelBuilder(BuildContext context) => SignupViewModel();
}
