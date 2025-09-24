import 'package:community_alarm/base/base.dart';
import 'package:community_alarm/ui/dialogs/progress/progress_dialog_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

class ProgressDialog extends StackedView<ProgressDialogModel> {
  final DialogRequest request;
  final Function(DialogResponse) completer;

  const ProgressDialog({
    Key? key,
    required this.request,
    required this.completer,
  }) : super(key: key);

  @override
  Widget builder(
    BuildContext context,
    ProgressDialogModel viewModel,
    Widget? child,
  ) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      elevation: 0,
      backgroundColor: Colors.white,
      child: Padding(
        padding: UIHelper.paddingSymmetric(
            vspacing: Spacing.large, hspacing: Spacing.medium),
        child: Row(
          children: [
            UIHelper.horizontalSpaceSmall,
            SizedBox(
                width: 28.r,
                height: 28.r,
                child: const CircularProgressIndicator(strokeWidth: 2)),
            UIHelper.horizontalSpaceLarge,
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.w),
              child: const Text(
                "Please wait...",
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  ProgressDialogModel viewModelBuilder(BuildContext context) =>
      ProgressDialogModel();
}
