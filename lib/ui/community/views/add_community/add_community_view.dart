import 'package:community_alarm/base/base.dart';
import 'package:community_alarm/base/widgets/appbar/base_appbar.dart';
import 'package:community_alarm/base/widgets/buttons/primary_button.dart';
import 'package:community_alarm/base/widgets/default_scaffold.dart';
import 'package:community_alarm/base/widgets/input_field/base_text_field.dart';
import 'package:community_alarm/ui/common/ui_helpers.dart';
import 'package:flutter/material.dart';

import 'view_model/add_community_viewmodel.dart';

/// Add Community View with form to create a new community
///
/// Has a form with community name field and submit button
/// When click submit, creates a new community
class AddCommunityView extends BaseStackedView<AddCommunityViewModel> {
  const AddCommunityView({super.key});

  @override
  Widget builder(
    BuildContext context,
    AddCommunityViewModel viewModel,
    Widget? child,
  ) {
    return DefaultScaffold(
      appBar: BaseAppBar(
        title: "Add Community",
        showBackButton: true,
        onBackPressed: () => viewModel.goBack(),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: viewModel.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              verticalSpaceLarge,
              BaseTextField(
                controller: viewModel.communityNameController,
                labelText: "Community Name",
                hintText: "Enter community name",
                validator: viewModel.validateCommunityName,
                titleText: "Community Name",
              ),
              verticalSpaceLarge,
              PrimaryButton(
                buttonText: 'Create Community',
                onTap: () {
                  viewModel.createCommunity();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  AddCommunityViewModel viewModelBuilder(context) => AddCommunityViewModel();
}
