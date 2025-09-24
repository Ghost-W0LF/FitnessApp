import 'package:community_alarm/ui/auth/viewmodel/login_viewmodel.dart';
import 'package:community_alarm/ui/auth/widgets/login_body_widget.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

/// A view that displays the login screen.
///
/// The login screen includes a modern UI with email and password fields,
/// login button, and navigation options for registration and forgot password.
class LoginView extends StackedView<LoginViewModel> {
  /// Creates a LoginView widget.
  const LoginView({super.key});

  @override
  Widget builder(
    BuildContext context,
    LoginViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: const LoginBodyWidget(),
      ),
    );
  }

  @override
  LoginViewModel viewModelBuilder(
    BuildContext context,
  ) =>
      LoginViewModel();
}
