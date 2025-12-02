library;

import 'package:community_alarm/base/utils/route_helper.dart';
import 'package:community_alarm/base/widgets/text/body_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Base Appbar with default theme color in background and white color in text
///
/// Has configurable title, back button show or hide with callback
/// Title is required
/// Back button is optional, default is back to previous view
class BaseAppBar extends StatelessWidget implements PreferredSizeWidget {
  /// Title to display on the AppBar
  final String title;

  /// Flag to center the title or not
  final bool centerTitle;

  /// Elevation of the AppBar (shadow depth)
  final double? elevation;

  /// Callback function when the shopping cart icon is tapped.
  final VoidCallback? onTapShoppingCart;

  /// Callback function when the notifications icon is tapped.
  final VoidCallback? onTapNotifications;

  /// Flag to show the leading icon or not
  final bool? automaticallyImplyLeading;

  /// Height of the AppBar, default is 56
  final double? height;

  /// Bottom widget
  final PreferredSizeWidget? bottom;

  /// Background color of the AppBar
  final Color? backgroundColor;

  /// Icon color
  final Color? iconColor;

  /// List of actions (icons, buttons) to show on the right side of the AppBar
  final List<Widget>? actions;

  /// Leading widget
  final Widget? leading;

  /// Title color
  final Color? titleColor;

  /// Icon color
  final Color? circleColor;

  /// Leading width
  final double? leadingWidth;

  /// Hide action Button
  final bool isActionVisible;

  final bool cartHasItems;

  final bool notificationHasItems;

  /// BaseAppBar is a custom AppBar.
  ///
  /// It has a shopping cart and notifications icon on the right side.
  ///
  /// It has a badge on the shopping cart and notifications icon to show if there are any items in the cart or notifications.

  const BaseAppBar(
      {
    super.key,
    required this.title,
    this.onTapShoppingCart,
    this.onTapNotifications,
    this.elevation,
    this.backgroundColor,
    this.height,
    this.bottom,
    this.automaticallyImplyLeading,
    this.leading,
    this.centerTitle = false,
    this.actions,
    this.circleColor,
    this.iconColor,
    this.isActionVisible = true,
    this.titleColor,
    this.leadingWidth,
    this.cartHasItems = false,
    this.notificationHasItems = false,
  });

  @override
  Widget build(BuildContext context) {
    return PreferredSize(
      preferredSize: Size.fromHeight(height ?? 100),
      child: AppBar(
        surfaceTintColor: Colors.transparent,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: backgroundColor,
        ),
        leadingWidth: leadingWidth ?? 80.h,
        bottom: bottom,
        leading:
            leading ??
            IconButton(
              onPressed: () {
                Go.router.back();
              },
              icon: Icon(Icons.arrow_back_ios),
            ),
        toolbarHeight: height ?? 72,
        backgroundColor: backgroundColor ?? Colors.white,
        automaticallyImplyLeading: automaticallyImplyLeading ?? true,
        centerTitle: centerTitle,
        elevation: elevation,
        title: BodyTextWidget(text: title, color: titleColor ?? Colors.black),
        actions: actions,
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height ?? 64);
}
