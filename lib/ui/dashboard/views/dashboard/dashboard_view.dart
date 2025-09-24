import 'package:flutter/material.dart';
import 'package:community_alarm/base/base.dart';
import 'package:community_alarm/base/widgets/appbar/base_appbar.dart';
import 'package:community_alarm/base/widgets/buttons/primary_button.dart';
import 'package:community_alarm/base/widgets/default_scaffold.dart';
import 'package:community_alarm/base/widgets/drop_down/base_drop_down_button.dart';
import 'package:community_alarm/ui/common/ui_helpers.dart';

import 'view_model/dashboard_viewmodel.dart';

/// Dashboard View with option of 'Register' and 'Verify'
///
/// Has 'Register' and 'Verify' buttons at center of the screen
/// When click in register, open register view
/// When click in verify, open verify view
class DashboardView extends BaseStackedView<DashboardViewModel> {
  const DashboardView({super.key});

  @override
  Widget builder(
    BuildContext context,
    DashboardViewModel viewModel,
    Widget? child,
  ) {
    final List<DropdownMenuItem<String>> items = [];
    String value = 'Option 1';

    return DefaultScaffold(
      appBar: BaseAppBar(
        title: "Home",
      ),
      // Center buttons
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          BaseDropdownButton<String>(
              hint: const Text('Select an option'),
              items: items,
              value: value,
              onChanged: (String? value) {}),
          PrimaryButton(
              buttonText: 'Register',
              onTap: () {
                viewModel.navigateToRegister();
              }),
          verticalSpaceMedium,
          PrimaryButton(
              buttonText: 'Verify',
              onTap: () {
                viewModel.navigateToVerify();
              }),
        ],
      ),
    );
  }

  @override
  DashboardViewModel viewModelBuilder(context) => DashboardViewModel();
}
