import 'package:flutter/material.dart';
import 'package:base_project/base/utils/base_stacked_view.dart';
import 'package:base_project/base/widgets/appbar/base_appbar.dart';
import 'package:base_project/base/widgets/default_scaffold.dart';

import 'view_model/register_viewmodel.dart';

class RegisterView extends BaseStackedView<RegisterViewModel> {
  const RegisterView({super.key});

  @override
  Widget builder(
    BuildContext context,
    RegisterViewModel viewModel,
    Widget? child,
  ) {
    return DefaultScaffold(
      appBar: BaseAppBar(title: 'Register'),
      body: Column(
        children: [
          Text('Register'),
        ],
      ),
    );
  }

  @override
  RegisterViewModel viewModelBuilder(context) => RegisterViewModel();
}
