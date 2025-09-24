import 'package:flutter/material.dart';
import 'package:community_alarm/base/utils/ui_helper.dart';
import 'package:community_alarm/base/widgets/appbar/base_appbar.dart';

/// Default scaffold widget with left and right padding
///
/// Has configurable padding, default is small
/// Has required body widget
/// Has required appbar
class DefaultScaffold extends StatelessWidget {
  const DefaultScaffold({super.key, required this.body, this.appBar});

  final Widget body;
  final BaseAppBar? appBar;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar,
      body: Padding(
        padding: UIHelper.paddingHorizontal(spacing: Spacing.medium),
        child: body,
      ),
    );
  }
}
