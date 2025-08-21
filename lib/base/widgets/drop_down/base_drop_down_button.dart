import 'package:flutter/material.dart';
import 'package:dropdown_button2/dropdown_button2.dart';

class BaseDropdownButton<T> extends StatelessWidget {
  const BaseDropdownButton({
    super.key,
    required this.items,
    required this.value,
    required this.onChanged,
    this.hint,
    this.dropdownWidth,
    this.dropdownMaxHeight,
    this.isExpanded = true,
  });

  final List<DropdownMenuItem<T>> items;
  final T? value;
  final void Function(T?) onChanged;
  final Widget? hint;
  final double? dropdownWidth;
  final double? dropdownMaxHeight;
  final bool isExpanded;

  @override
  Widget build(BuildContext context) {
    return DropdownButton2<T>(
      isExpanded: isExpanded,
      value: value,
      items: items,
      onChanged: onChanged,
      hint: hint,
      buttonStyleData: const ButtonStyleData(
        padding: EdgeInsets.symmetric(horizontal: 16),
        height: 48,
      ),
      dropdownStyleData: DropdownStyleData(
        
        maxHeight: dropdownMaxHeight ?? 200,
        width: dropdownWidth,
        padding: EdgeInsets.zero,
        decoration: BoxDecoration(
          border: Border.all(
            color: Colors.grey.shade300,
            width: 5,
          ),
          borderRadius: BorderRadius.circular(8),
          color: Colors.white,
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 4,
            ),
          ],
        ),
      ),
      menuItemStyleData: const MenuItemStyleData(
        padding: EdgeInsets.symmetric(horizontal: 16),
      ),
    );
  }
}
