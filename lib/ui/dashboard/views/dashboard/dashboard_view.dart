import 'package:community_alarm/base/base.dart';
import 'package:community_alarm/base/widgets/appbar/base_appbar.dart';
import 'package:community_alarm/base/widgets/buttons/primary_button.dart';
import 'package:community_alarm/base/widgets/default_scaffold.dart';
import 'package:community_alarm/base/widgets/text/title_text.dart';
import 'package:community_alarm/ui/common/ui_helpers.dart';
import 'package:flutter/material.dart';

import 'view_model/dashboard_viewmodel.dart';

/// Dashboard View with community information
///
/// Shows user's community name if exists
/// Shows 'Add Community' button if user doesn't have a community
class DashboardView extends BaseStackedView<DashboardViewModel> {
  const DashboardView({super.key});

  @override
  Widget builder(
    BuildContext context,
    DashboardViewModel viewModel,
    Widget? child,
  ) {
    return DefaultScaffold(
      appBar: BaseAppBar(
        title: "Home",
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (viewModel.isLoading) ...[
              const CircularProgressIndicator(),
              verticalSpaceMedium,
              const Text('Loading...'),
            ] else if (viewModel.hasCommunity) ...[
              Icon(
                Icons.group,
                size: 64,
                color: Theme.of(context).primaryColor,
              ),
              verticalSpaceMedium,
              TitleTextWidget(
                text: 'Your Community',
                textAlign: TextAlign.center,
              ),
              verticalSpaceSmall,
              Text(
                viewModel.userCommunityName ?? 'Unknown',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).primaryColor,
                    ),
                textAlign: TextAlign.center,
              ),
              verticalSpaceLarge,
              PrimaryButton(
                buttonText: 'Refresh',
                onTap: () {
                  viewModel.refreshCommunity();
                },
              ),
            ] else ...[
              Icon(
                Icons.group_add,
                size: 64,
                color: Theme.of(context).primaryColor,
              ),
              verticalSpaceMedium,
              TitleTextWidget(
                text: 'Create Your Community',
                textAlign: TextAlign.center,
              ),
              verticalSpaceSmall,
              const Text(
                'Join or create a community to get started',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
              verticalSpaceLarge,
              PrimaryButton(
                buttonText: 'Add Community',
                onTap: viewModel.canAddCommunity
                    ? () {
                        viewModel.navigateToAddCommunity();
                      }
                    : () {},
              ),
            ],
          ],
        ),
      ),
    );
  }

  @override
  DashboardViewModel viewModelBuilder(context) => DashboardViewModel();
}
