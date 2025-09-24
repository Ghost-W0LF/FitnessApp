import 'package:community_alarm/base/utils/injector.config.dart';
import 'package:injectable/injectable.dart';
import 'package:stacked/stacked_annotations.dart';

final getIt = StackedLocator.instance;

@injectableInit
Future<void> injectSingletons() async => getIt.locator.init();
