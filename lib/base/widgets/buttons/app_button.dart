
import 'package:community_alarm/base/base.dart';
import 'package:community_alarm/base/widgets/loading_indicator/loading_indicator.dart';
import 'package:community_alarm/base/widgets/text/body_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppButton extends StatelessWidget {
  /// Creates a [AppButton]
  ///
  /// [buttonText] and [onTap] are required
  const AppButton._({
    super.key,
    required this.buttonText,
    required this.onTap,
    this.height,
    this.width,
    this.buttonColor = Colors.red,
    this.textColor = Colors.white,
    this.borderColor,
    this.prefixIcon = const SizedBox(),
    this.isDisabled = false,
    this.isLoading = false,
    this.textType = TextType.medium,
    this.fontWeight = FontWeight.w400,
    this.borderRadius,
    this.padding,
    this.isCompact = false,
  });

  factory AppButton.primary({
    Key? key,
    required String buttonText,
    required Function() onTap,
    double? height,
    double? width,
    bool isDisabled = false,
    Color? borderColor,
    bool isLoading = false,
    Widget prefixIcon = const SizedBox(),
    Color? buttonColor,
    EdgeInsets? padding,
    Color? textColor,
    bool isCompact = false,
    FontWeight fontWeight = FontWeight.w400,
    TextType textType = TextType.medium,
  }) {
    return AppButton._(
      key: key,
      buttonText: buttonText,
      onTap: onTap,
      height: height,
      isCompact: isCompact,
      width: width,
      textColor: textColor ?? Colors.white,
      borderColor: borderColor,
      prefixIcon: prefixIcon,
      fontWeight: fontWeight,
      buttonColor: buttonColor ?? Colors.red, // Default primary color
      isDisabled: isDisabled,
      isLoading: isLoading,
      textType: textType,
      padding: padding,
    );
  }

  factory AppButton.secondary({
    Key? key,
    required String buttonText,
    required Function() onTap,
    double? height,
    double? width,
    Widget prefixIcon = const SizedBox(),
    bool isDisabled = false,
    bool isLoading = false,
    Color? buttonColor,
    FontWeight fontWeight = FontWeight.w400,
    TextType textType = TextType.medium,
    double? borderRadius,
    Color? textColor,
    bool isCompact = false,
    Color? borderColor,
    EdgeInsets? padding,
  }) {
    return AppButton._(
      key: key,
      buttonText: buttonText,
      onTap: onTap,
      height: height,
      isCompact: isCompact,
      prefixIcon: prefixIcon,
      width: width,
      borderColor: borderColor,
      fontWeight: fontWeight,
      textColor: textColor ?? Colors.red,
      buttonColor:
          buttonColor ?? Colors.blue, // Default secondary color
      isDisabled: isDisabled,
      isLoading: isLoading,
      textType: textType,
      borderRadius: borderRadius,
      padding: padding,
    );
  }

  factory AppButton.border({
    Key? key,
    required String buttonText,
    required Function() onTap,
    double? height,
    double? width,
    EdgeInsets? padding,
    Widget prefixIcon = const SizedBox(),
    bool isDisabled = false,
    bool isLoading = false,
    Color? buttonColor,
    double? borderRadius,
    Color? borderColor,
    FontWeight fontWeight = FontWeight.w400,
    Color? textColor,
    TextType textType = TextType.medium,
  }) {
    return AppButton._(
      key: key,
      buttonText: buttonText,
      textType: textType,
      onTap: onTap,
      height: height,
      borderRadius: borderRadius,
      prefixIcon: prefixIcon,
      fontWeight: fontWeight,
      width: width,
      padding: padding,
      buttonColor: buttonColor ?? Colors.transparent,
      borderColor: borderColor ?? Colors.red,
      textColor: textColor ?? Colors.red,
      isDisabled: isDisabled,
      isLoading: isLoading,
    );
  }

  /// Function to be called when button is tapped
  final Function() onTap;

  final bool isCompact;

  /// Flag to show loading indicator
  final bool isLoading;

  /// Button label
  final String buttonText;

  /// Flag to disable button
  final bool isDisabled;
  final double? height;

  /// Button width
  final double? width;

  /// Button color
  final Color buttonColor;

  /// Text color
  final Color textColor;

  /// Border color
  final Color? borderColor;

  /// Text type
  final TextType textType;

  /// Font weight
  final FontWeight fontWeight;

  /// Prefix icon
  final Widget prefixIcon;

  /// border Radius,
  final double? borderRadius;

  /// Padding inside button
  final EdgeInsets? padding;
  @override
  Widget build(BuildContext context) {
    final double resolvedHeight = height ?? (isCompact ? 0.037.sh : 0.05.sh);

    return IgnorePointer(
      ignoring: isDisabled,
      child: InkWell(
        splashColor: buttonColor.withOpacity(0.2),
        onTap: onTap,
        child: Container(
          margin: UIHelper.paddingHorizontal(spacing: Spacing.xxsmall),
          width: width,
          height: resolvedHeight,
          decoration: BoxDecoration(
            color: buttonColor,
            borderRadius: BorderRadius.circular(borderRadius ?? 5.r),
            border: borderColor != null
                ? Border.all(color: borderColor!, width: 1.w)
                : null,
          ),
          child: Center(
            child: !isLoading
                ? Padding(
                    padding: padding ??
                        EdgeInsets.symmetric(
                          vertical: isCompact ? 3.h : 6.h, // 👈 thinner padding
                          horizontal: 10.w,
                        ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        prefixIcon,
                        if (prefixIcon != const SizedBox())
                          UIHelper.horizontalSpaceXSmall,
                        Flexible(
                          child: BodyTextWidget(
                            textType: textType,
                            text: buttonText,
                            color: textColor,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            fontWeight: fontWeight,
                          ),
                        ),
                      ],
                    ),
                  )
                : const LoadingIndicator(),
          ),
        ),
      ),
    );
  }
}
