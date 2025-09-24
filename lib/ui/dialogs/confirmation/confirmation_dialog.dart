import 'package:community_alarm/base/base.dart';
import 'package:community_alarm/ui/common/ui_helpers.dart';
import 'package:community_alarm/ui/dialogs/confirmation/confirmation_dialog_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';

class ConfirmationDialog extends StackedView<ConfirmationDialogModel> {
  final DialogRequest request;
  final Function(DialogResponse) completer;

  const ConfirmationDialog({
    Key? key,
    required this.request,
    required this.completer,
  }) : super(key: key);

  @override
  Widget builder(
    BuildContext context,
    ConfirmationDialogModel viewModel,
    Widget? child,
  ) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
      backgroundColor: Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        request.title ?? 'Confirmation',
                      ),
                      UIHelper.verticalSpaceSmall,
                      if (request.description != null) ...[
                        Text(
                          request.description!,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.black,
                          ),
                          maxLines: 3,
                          softWrap: true,
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
            UIHelper.verticalSpaceMedium,
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                    onPressed: () =>
                        completer(DialogResponse(confirmed: false)),
                    child: Text(
                      request.secondaryButtonTitle ?? "No",
                      style: const TextStyle(color: Colors.red),
                    )),
                UIHelper.horizontalSpaceSmall,
                InkWell(
                  onTap: () => completer(DialogResponse(confirmed: true)),
                  child: Container(
                      height: 0.04.sh,
                      width: 0.2.sw,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: AppTheme.primaryColor(context),
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: Text(
                        request.mainButtonTitle ?? "Yes",
                        style: const TextStyle(color: Colors.white),
                      )),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  ConfirmationDialogModel viewModelBuilder(BuildContext context) =>
      ConfirmationDialogModel();
}
