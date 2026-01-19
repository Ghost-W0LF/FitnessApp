import 'package:base_project/app/app.locator.dart';
import 'package:flutter/material.dart';
import 'package:stacked_services/stacked_services.dart';

class Go {
  Go._();

  static final router = locator<NavigationService>();

  static GlobalKey<NavigatorState>? get stackedNavigatorKey =>
      StackedService.navigatorKey;
  static bool get canPop =>
      stackedNavigatorKey?.currentState?.canPop() ?? false;
  static void pop() {
    stackedNavigatorKey?.currentState?.pop();
  }
}
