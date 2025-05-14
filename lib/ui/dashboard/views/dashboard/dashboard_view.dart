import 'package:baseapp/base/base.dart';
import 'package:flutter/material.dart';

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
    return Scaffold();
  }

  @override
  DashboardViewModel viewModelBuilder(context) => DashboardViewModel();
}
