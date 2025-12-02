import 'package:community_alarm/base/widgets/scaffold/base_app_scaffold.dart';
import 'package:flutter/material.dart';
import 'package:community_alarm/base/base.dart';

import 'package:community_alarm/ui/user/views/login/view_model/login_viewmodel.dart';
import 'package:community_alarm/ui/user/views/login/widgets/login_body_widget.dart';

/// A view that displays the login screen.
///
/// The login screen includes an app bar with a help icon and a body with the login form.
class LoginView extends BaseStackedView<LoginViewModel> {
  /// Creates a LoginView widget.
  const LoginView({Key? key}) : super(key: key);

  @override
  Widget builder(
    BuildContext context,
    LoginViewModel viewModel,
    Widget? child,
  ) {
    return BaseAppScaffold(body: LoginBodyWidget());
  }

  @override
  LoginViewModel viewModelBuilder(BuildContext context) => LoginViewModel();
}
