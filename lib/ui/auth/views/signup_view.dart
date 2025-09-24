import 'package:community_alarm/ui/auth/viewmodel/signup_viewmodel.dart';
import 'package:community_alarm/ui/auth/widgets/signup_body_widget.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

/// A view that displays the signup screen.
///
/// The signup screen includes a modern UI with name, email and password fields,
/// signup button, and navigation options to go back to login.
class SignupView extends StackedView<SignupViewModel> {
  /// Creates a SignupView widget.
  const SignupView({super.key});

  @override
  Widget builder(
    BuildContext context,
    SignupViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: const SignupBodyWidget(),
      ),
    );
  }

  @override
  SignupViewModel viewModelBuilder(
    BuildContext context,
  ) =>
      SignupViewModel();
}
