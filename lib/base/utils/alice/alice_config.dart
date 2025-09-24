import 'package:community_alarm/network/network.dart';
import 'package:flutter_alice/alice.dart';
import 'package:injectable/injectable.dart';
import 'package:stacked_services/stacked_services.dart';

/// AliceConfig for module alice
///
/// It will instantiate the Alice and its configuration
/// with constructor call disabled
@lazySingleton
class AliceConfig {
  final _alice = Alice();
  Alice get alice => _alice;
  void setAppNavigatorKey() {
    if (kDebugMode) {
      alice.setNavigatorKey(StackedService.navigatorKey!);
    }
  }
}
