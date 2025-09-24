import 'package:flutter/material.dart';
import 'package:community_alarm/base/utils/base_stacked_view.dart';
import 'package:community_alarm/base/widgets/appbar/base_appbar.dart';
import 'package:community_alarm/base/widgets/default_scaffold.dart';

import 'view_model/verify_viewmodel.dart';

class VerifyView extends BaseStackedView<VerifyViewModel> {
  const VerifyView({Key? key}) : super(key: key);

  @override
  Widget builder(
    BuildContext context,
    VerifyViewModel viewModel,
    Widget? child,
  ) {
    return DefaultScaffold(
      appBar: BaseAppBar(title: 'Verify'),
      body: Column(
        children: [
          Text('Verify'),
        ],
      ),
    );
  }

  @override
  VerifyViewModel viewModelBuilder(context) => VerifyViewModel();
}
