import 'package:baseapp/base/utils/app_color.dart';
import 'package:baseapp/base/utils/app_theme.dart';
import 'package:baseapp/base/utils/ui_helper.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Custom dropdown widget used in our app.
///
/// It uses dropdown_search package for search and list shrink wrap feature.
///
/// @param: itemList is mandatory, which takes list of object or string.
/// All other @param are optional.
///
/// Add showSearchBox=true to enable search Feature.
class BaseDropdownField extends StatefulWidget {
  /// Dropdown label text. Label text will be null if [hintText] is given
  final String? labelText;

  /// Dropdown hint text. [hintText] will override the [labelText] if it is not
  /// null.
  final String? hintText;

  /// Takes List of object
  ///
  /// By default item uses object.name, if obejct doesn't have .name ,
  /// then use dropdownBuilder & popupItemBuilder
  ///
  /// If we pass List of string, we must pass isListAsString=true,
  /// defualt is false
  final List<dynamic> itemList;

  /// Hint for search field
  final String? searchHintText;

  /// Initial selected dropdown value
  final dynamic selectedItem;

  /// On dropdown selected
  final Function(dynamic item)? onChanged;

  /// Dropdown validator
  final String? Function(dynamic value)? validator;

  /// Max dropdown list height.
  final double? maxHeight;

  /// Shrink dropdown list to minimum context height
  final bool? shrinkHeight;

  /// Padding inside dropdown
  final EdgeInsetsGeometry? contentPadding;

  /// Padding outside dropdown
  final EdgeInsetsGeometry? margin;

  /// Flag to determine if dropdown can we changed or not
  final bool? enabled;

  /// Add custom widget to selected dropdown item
  ///
  /// If this is null selected item shows text from item.name
  final Widget Function(BuildContext context, dynamic item)? dropdownBuilder;

  /// Add custom widget to dropdown list item
  final Widget Function(
          BuildContext context, dynamic object, bool disabledItemFn)?
      popupItemBuilder;

  /// Flag to determine if list item is string or an object
  final bool? isListAsString;

  /// Enable and disable search field in dropdown.
  ///
  /// Default is false
  final bool showSearchBox;

  /// Dropdown field style as filled.
  final bool isFilled;
  // We use Globalkey with DropdownSearchState to reset our dropdown from other
  // widget / event.
  final GlobalKey<DropdownSearchState>? dropdownKey;

  /// Custom filter for dropdown search feature
  final bool Function(dynamic item, String searchText)? filterFn;

  /// Title text above our dropdown widget. This field is optional
  final String? titleText;

  /// Custom dropdown widget used in our app.
  ///
  /// It uses dropdown_search package for search and list shrink wrap feature.
  ///
  /// @param: itemList is mandatory, which takes list of object or string.
  /// All other @param are optional.
  ///
  /// Add showSearchBox=true to enable search Feature.
  ///
  /// Use [titleText] to add a text wigget above our field
  ///
  /// Note: By default label doesn't work with dropdown search package if we use
  /// dropdownBuilder cannot return null
  /// So we maintain our own variable named [itemIsSelected] and return null
  /// if item is not selected
  const BaseDropdownField({
    Key? key,
    this.labelText,
    required this.itemList,
    this.selectedItem,
    this.onChanged,
    this.validator,
    this.maxHeight,
    this.shrinkHeight,
    this.contentPadding,
    this.enabled,
    this.dropdownBuilder,
    this.popupItemBuilder,
    this.isListAsString,
    this.showSearchBox = false,
    this.isFilled = true,
    this.dropdownKey,
    this.margin,
    this.searchHintText,
    this.filterFn,
    this.titleText,
    this.hintText,
  }) : super(key: key);

  @override
  State<BaseDropdownField> createState() => _BaseDropdownFieldState();
}

class _BaseDropdownFieldState extends State<BaseDropdownField> {
  /// By default label doesn't work with dropdown search package if we use
  /// dropdownBuilder cannot return null
  /// So we maintain our own variable and return null if item is not selected
  bool itemIsSelected = false;
  @override
  void initState() {
    super.initState();

    /// Note we maintain our own [itemIsSelected] variable to determine if
    /// we should label or not
    ///
    /// So on initState we must set itemIsSelected to [true] if [selectedItem]
    /// is not null
    if (widget.selectedItem != null) {
      itemIsSelected = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin:
          widget.margin ?? UIHelper.paddingVertical(spacing: Spacing.medium),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTitleWidget(),
          DropdownSearch(
            key: widget.dropdownKey,
            enabled: widget.enabled ?? true,
            filterFn: widget.filterFn ??
                (dynamic item, searchText) => _filterByName(item, searchText),
            popupProps: _buildPopupProps(context),
            items: widget.itemList,
            selectedItem: widget.selectedItem,
            onChanged: (dynamic value) => _handleOnChange(value),
            dropdownBuilder: (itemIsSelected)
                ? (context, dynamic selectedItem) =>
                    _buildDropdownBuilder(context, selectedItem)
                : null,
            dropdownButtonProps: _buildDopdownButtonProps(context),
            validator: widget.validator,
            dropdownDecoratorProps: _buildDropDownDecoratorProps(context),
          ),
        ],
      ),
    );
  }

  Widget _buildTitleWidget() {
    if (widget.titleText != null) {
      return Padding(
        padding:
            UIHelper.paddingOnly(left: Spacing.xsmall, bottom: Spacing.xsmall),
        child: Text(widget.titleText ?? ""),
      );
    } else {
      return const SizedBox.shrink();
    }
  }

  void _handleOnChange(value) {
    setState(() {
      itemIsSelected = true;
    });
    if (widget.onChanged != null) {
      widget.onChanged!(value);
    }
  }

  DropdownButtonProps _buildDopdownButtonProps(BuildContext context) {
    return DropdownButtonProps(
      icon: Icon(
        Icons.expand_more,
        color: AppTheme.secondaryColor(context),
      ),
    );
  }

  bool _filterByName(item, String searchText) {
    late final String text;
    if (widget.isListAsString == true) {
      text = item.toString();
    } else {
      text = item.name.toString();
    }
    return _searchByText(text, searchText);
  }

  Widget _buildDropdownBuilder(BuildContext context, selectedItem) {
    if (widget.dropdownBuilder != null) {
      return widget.dropdownBuilder!(context, selectedItem);
    } else {
      return Text(
        (widget.isListAsString == true)
            ? selectedItem.toString()
            : selectedItem.name.toString(),
        maxLines: 1,
        style: AppTheme.bodySmallTextStyle(context)?.copyWith(
          color: AppColor.whiteColor,
          overflow: TextOverflow.ellipsis,
        ),
      );
    }
  }

  PopupProps<dynamic> _buildPopupProps(BuildContext context) {
    return PopupProps.menu(
      searchDelay: const Duration(milliseconds: 100),
      fit: FlexFit.loose,
      constraints: BoxConstraints(
        maxHeight: widget.maxHeight ?? UIHelper.halfScreenWidth(context),
      ),
      searchFieldProps: _buildSearchFieldProps(context),
      showSearchBox: widget.showSearchBox,
      itemBuilder: widget.popupItemBuilder ??
          (context, dynamic item, _) {
            return Container(
              color: AppColor.whiteColor,
              child: Padding(
                padding: UIHelper.paddingAll(spacing: Spacing.medium),
                child: Text(
                  (widget.isListAsString == true)
                      ? item.toString()
                      : item.name.toString(),
                  maxLines: 1,
                  style: AppTheme.bodySmallTextStyle(context)?.copyWith(
                      overflow: TextOverflow.ellipsis,
                      color: AppColor.whiteColor),
                ),
              ),
            );
          },
    );
  }

  TextFieldProps _buildSearchFieldProps(BuildContext context) {
    return TextFieldProps(
      style: AppTheme.bodySmallTextStyle(context)
          ?.copyWith(color: AppColor.whiteColor),
      decoration: InputDecoration(
        hintText: widget.searchHintText,
        fillColor: AppColor.whiteColor,
        filled: widget.isFilled,
        contentPadding: (widget.contentPadding) ??
            UIHelper.paddingHorizontal(spacing: Spacing.medium),
        border: OutlineInputBorder(
          borderSide:
              BorderSide(color: AppTheme.primaryColor(context), width: 1.0),
          borderRadius: BorderRadius.circular(8.0.r),
        ),
      ),
    );
  }

  DropDownDecoratorProps _buildDropDownDecoratorProps(BuildContext context) {
    return DropDownDecoratorProps(
      baseStyle: AppTheme.bodySmallTextStyle(context)
          ?.copyWith(overflow: TextOverflow.ellipsis),
      dropdownSearchDecoration: InputDecoration(
        fillColor: AppColor.whiteColor,
        filled: widget.isFilled,
        contentPadding: (widget.contentPadding) ??
            UIHelper.paddingHorizontal(spacing: Spacing.medium),
        hintStyle: AppTheme.bodySmallTextStyle(context)
            ?.copyWith(color: AppColor.whiteColor),
        labelStyle: AppTheme.bodySmallTextStyle(context),
        errorStyle: AppTheme.bodySmallTextStyle(context),
        labelText: (widget.hintText == null) ? widget.labelText ?? "" : null,
        hintText: widget.hintText ?? "",
        errorBorder: OutlineInputBorder(
          borderSide:
              BorderSide(color: AppTheme.primaryColor(context), width: 1.0),
          borderRadius: BorderRadius.circular(UIHelper.cornerRadiusTinySize),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
              color: AppTheme.onSurfaceColor(context).withOpacity(0.4),
              width: 1.0),
          borderRadius: BorderRadius.circular(UIHelper.cornerRadiusTinySize),
        ),
        border: OutlineInputBorder(
          borderSide:
              BorderSide(color: AppTheme.primaryColor(context), width: 1.0),
          borderRadius: BorderRadius.circular(UIHelper.cornerRadiusTinySize),
        ),
      ),
    );
  }

  /// Return true searchText Matches given string
  /// Else false
  bool _searchByText(String? item, String searchText) {
    if (item == null) return false;
    final String value = item.toLowerCase();
    final searchValue = searchText.toLowerCase();
    if (value.startsWith(searchValue)) return true;
    return false;
  }
}
