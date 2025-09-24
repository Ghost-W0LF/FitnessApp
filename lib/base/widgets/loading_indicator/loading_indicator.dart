import 'package:community_alarm/base/utils/app_color.dart';
import 'package:flutter/material.dart';

class LoadingIndicator extends StatelessWidget {
  const LoadingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return const CircularProgressIndicator(
      strokeWidth: 1.5,
      color: AppColor.whiteColor,
    );
  }
}
