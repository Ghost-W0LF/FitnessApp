/// Model class used in checkbox with label.
class CheckboxLabelModel {
  /// Label text value.
  final String text;

  /// Checkbox label type. It can be clickable and non-clickable
  ///
  /// Default value is [nonClickable]
  final CheckboxLabelType checkboxLabelType;

  /// On label clicked if checkboxLabelType is clickable.
  final Function() onTap;

  /// Model class used in checkbox with label.
  CheckboxLabelModel(
      {required this.text,
      this.checkboxLabelType = CheckboxLabelType.nonClickable,
      required this.onTap});
}

enum CheckboxLabelType { clickable, nonClickable }
