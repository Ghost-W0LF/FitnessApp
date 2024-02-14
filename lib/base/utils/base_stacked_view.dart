import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

abstract class BaseStackedView<T extends ChangeNotifier>
    extends StackedView<T> {
  const BaseStackedView({super.key});
}
