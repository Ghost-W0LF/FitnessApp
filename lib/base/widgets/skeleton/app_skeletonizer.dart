import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';

class AppSkeletonizer extends StatelessWidget {
  /// Whether to enable skeleton or not
  final bool isSkeletonEnabled;

  /// Widget to display
  final Widget child;

  /// Creates a [AppSkeletonizer] widget
  ///
  /// [child] is required
  const AppSkeletonizer(
      {super.key, required this.child, this.isSkeletonEnabled = false});

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: isSkeletonEnabled,
      child: child,
    );
  }
}
