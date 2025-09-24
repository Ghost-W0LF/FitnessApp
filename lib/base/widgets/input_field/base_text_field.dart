import 'package:community_alarm/base/utils/app_color.dart';
import 'package:community_alarm/base/utils/app_theme.dart';
import 'package:community_alarm/base/utils/ui_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Base widget used to create TextField.
///
/// All params are optional.
class BaseTextField extends StatelessWidget {
  /// Textfield label text. Label text will be null if [hintText] is given
  final String? labelText;

  /// Dropdown hint text. [hintText] will override the [labelText] if it is not
  /// null.
  final String? hintText;

  /// Specify maxLength of text.
  final int? maxLength;

  /// Controls the text being edited.
  ///
  /// If null, this widget will create its own [TextEditingController] and initialize its [TextEditingController.text] with [initialValue].
  final TextEditingController? controller;

  /// Used to add initial value if controller is null.
  ///
  /// This will not be used if controller is not null.
  final String? initialValue;

  /// Used to define input field keyboard type.
  final TextInputType? keyboardType;

  /// Used to format text on each text change.
  final List<TextInputFormatter>? inputFormatters;

  /// Input validator shown below formfield when formState.validate() is called.
  final FormFieldValidator<String>? validator;

  /// Flag used to determine if textfield can be modified or not.
  final bool? enabled;

  /// Hide input text. Used for password field.
  final bool? obscureText;

  /// Used to hide counter if max length is defined.
  ///
  /// By default in textfield if maxLength is defined, we will observe that it
  /// has E.g. 0/0 counter which is not needed in our app. So, default value is False.
  final bool? disableCounterText;

  /// Add Suffix icon widget
  final Widget? suffixIcon;

  /// Add prefix widget
  final Widget? prefixIcon;

  /// Handle onTextChange event
  final Function(String? value)? onChanged;

  /// Handle onTap event.
  final Function()? onTap;

  /// Handle onSave event clicked in keyboard.
  final Function(String? value)? onSaved;

  /// Handle onConfirm event clciked in keyboard
  final Function(String? value)? onConfirmed;

  /// Change padding outside the textfield widget
  final EdgeInsetsGeometry? margin;

  /// Add padding to the text inside text field
  final EdgeInsetsGeometry? contentPadding;

  /// Change input text style
  final TextStyle? textStyle;

  /// Title text above our textfield widget. This field is optional.
  final String? titleText;

  /// Text field focus node
  final FocusNode? focusNode;

  /// Read only. Used when we want to just disable text field without changing
  /// its color.
  ///
  /// Default value is [false]
  final bool readOnly;

  /// Max lines for text field
  ///
  /// Default value is [1]
  final int? maxLines;

  final Color? fillColor;

  /// Base widget used to create TextField.
  ///
  /// All params are optional.
  ///
  /// Use [titleText] to add a text wigget above our field
  const BaseTextField({
    /// Creates a [FormField] that contains a [TextField].
    Key? key,
    this.labelText,
    this.maxLength,
    this.controller,
    this.onChanged,
    this.keyboardType,
    this.inputFormatters,
    this.validator,
    this.enabled = true,
    this.obscureText,
    this.disableCounterText = true,
    this.suffixIcon,
    this.initialValue,
    this.prefixIcon,
    this.onTap,
    this.onSaved,
    this.onConfirmed,
    this.margin,
    this.contentPadding,
    this.textStyle,
    this.titleText,
    this.hintText,
    this.readOnly = false,
    this.focusNode,
    this.maxLines = 1,
    this.fillColor = Colors.white,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: margin ?? UIHelper.paddingVertical(spacing: Spacing.medium),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTitleWidget(titleText),
          TextFormField(
            readOnly: readOnly,
            key: key,
            initialValue: initialValue,
            onTap: onTap,
            onSaved: onSaved,
            style: textStyle ??
                ((enabled == true)
                    ? AppTheme.bodySmallTextStyle(context)
                        ?.copyWith(color: AppColor.whiteColor)
                    : AppTheme.bodySmallTextStyle(context)
                        ?.copyWith(color: AppColor.whiteColor)),
            maxLength: maxLength,
            maxLines: maxLines,
            inputFormatters: inputFormatters,
            controller: controller,
            validator: validator,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            keyboardType: keyboardType,
            onFieldSubmitted: onConfirmed,
            obscureText: obscureText ?? false,
            focusNode: focusNode,
            decoration: InputDecoration(
              errorMaxLines: 2,
              labelText: labelText ?? "",
              hintText: hintText ?? "",
              suffixIcon: suffixIcon,
              contentPadding: contentPadding ??
                  UIHelper.paddingHorizontal(spacing: Spacing.medium),
              hintStyle: AppTheme.bodySmallTextStyle(context)
                  ?.copyWith(color: AppColor.whiteColor),
              labelStyle: AppTheme.bodySmallTextStyle(context),
              errorStyle: AppTheme.bodySmallTextStyle(context),
              errorBorder: OutlineInputBorder(
                borderSide: BorderSide(
                    color: AppTheme.primaryColor(context), width: 0.5.w),
                borderRadius:
                    BorderRadius.circular(UIHelper.cornerRadiusTinySize),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(
                    color: AppTheme.primaryColor(context), width: 0.5.w),
                borderRadius:
                    BorderRadius.circular(UIHelper.cornerRadiusTinySize),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(
                    color: AppTheme.onSurfaceColor(context).withOpacity(0.4),
                    width: 0.5.w),
                borderRadius:
                    BorderRadius.circular(UIHelper.cornerRadiusTinySize),
              ),
              border: OutlineInputBorder(
                borderSide: BorderSide(
                    color: AppTheme.primaryColor(context), width: 0.1.w),
                borderRadius:
                    BorderRadius.circular(UIHelper.cornerRadiusTinySize),
              ),
              prefixIcon: prefixIcon,
              counterText: (disableCounterText ?? false) ? "" : null,
              fillColor: fillColor ?? AppColor.whiteColor,
              filled: true,
              enabled: enabled!,
            ),
            onChanged: (changedValue) {
              if (onChanged != null) onChanged!(changedValue);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildTitleWidget(String? titleText) {
    if (titleText != null) {
      return Padding(
          padding: UIHelper.paddingOnly(
              left: Spacing.xsmall, bottom: Spacing.xsmall),
          child: Text(titleText));
    } else {
      return const SizedBox.shrink();
    }
  }
}
