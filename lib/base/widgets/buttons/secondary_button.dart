import 'package:community_alarm/base/base.dart';
import 'package:community_alarm/base/widgets/loading_indicator/loading_indicator.dart';
import 'package:community_alarm/base/widgets/text/body_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Secondary button widget with outline border
///
/// Outline and text color is primary color
class SecondaryButton extends StatelessWidget {
  const SecondaryButton(
      {super.key,
      required this.buttonText,
      required this.onTap,
      this.height,
      this.width,
      this.buttonColor,
      this.isDisabled = false,
      this.isLoading = false});

  final Function() onTap;
  final bool isLoading;
  final String buttonText;
  final bool isDisabled;
  final double? height;
  final double? width;
  final Color? buttonColor;
  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: isDisabled,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          margin: UIHelper.paddingHorizontal(spacing: Spacing.xxsmall),
          width: width ?? 1.sw,
          height: height ?? 0.05.sh,
          decoration: BoxDecoration(
            color: Colors.transparent, // Default color to primary from theme
            borderRadius: BorderRadius.circular(5),
            border: Border.all(
              color: AppTheme.primaryColor(context),
              width: 1.5,
            ),
          ),
          child: Align(
            alignment: Alignment.center,
            child: !isLoading
                ? BodyTextWidget(
                    textType: TextType.medium,
                    text: buttonText,
                    color: AppTheme.primaryColor(context),
                  )
                : const LoadingIndicator(),
          ),
        ),
      ),
    );
  }
}
