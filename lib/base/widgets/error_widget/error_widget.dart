import 'package:community_alarm/base/utils/ui_helper.dart';
import 'package:community_alarm/base/widgets/buttons/app_button.dart';
import 'package:community_alarm/base/widgets/text/body_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ErrorWidget extends StatelessWidget {
   final String reason;
  final VoidCallback? onRetry;
  const ErrorWidget({super.key, required this.reason, this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: UIHelper.paddingAll(spacing: Spacing.large),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            BodyTextWidget(
              text: reason,
              textAlign: TextAlign.center,
            ),
            UIHelper.verticalSpaceSmall,
            AppButton.primary(
                width: 0.2.sw,
                buttonText: "Retry",
                onTap: () {
                  if (onRetry != null) {
                    onRetry!();
                  }
                })
          ],
        ),
      ),
    );
  }
}