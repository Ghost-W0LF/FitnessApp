library;

import 'package:flutter/material.dart';
import 'package:community_alarm/base/utils/app_theme.dart';
import 'package:community_alarm/base/widgets/text/title_text.dart';

/// Base Appbar with default theme color in background and white color in text
///
/// Has configurable title, back button show or hide with callback
/// Title is required
/// Back button is optional, default is back to previous view
class BaseAppBar extends StatelessWidget implements PreferredSizeWidget {
  const BaseAppBar(
      {super.key, this.title, this.showBackButton = true, this.onBackPressed});

  final String? title;
  final bool showBackButton;
  final VoidCallback? onBackPressed;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppTheme.appThemeLight.colorScheme.primary,
      title: TitleTextWidget(text: title ?? ''),
      centerTitle: true,
      leading: showBackButton
          ? IconButton(
              onPressed: onBackPressed ?? () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back),
            )
          : null,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
