import 'package:flutter/material.dart';
import 'package:srhct_demo/base/base.dart';
import 'package:srhct_demo/base/widgets/appbar/base_appbar.dart';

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
    return Scaffold(
      appBar: BaseAppBar(
        title: "Home",
      ),
      body: Column(
        children: [
          Text("Home"),
        ],
      ),
    );
  }

  @override
  DashboardViewModel viewModelBuilder(context) => DashboardViewModel();
}
