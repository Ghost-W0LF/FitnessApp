import 'package:community_alarm/app/app.logger.dart';
import 'package:flutter/foundation.dart';
import 'package:logger/logger.dart';

/// Wrapper class to log events in console.
///
/// Takes [className] as parameter which in return accesses [getLogger] method
/// from StackedLogger. Logging is only done if the app is run in debug mode.
class LoggerHelper {
  /// The name of the class in [String] in which the logged is being accessed.
  final String className;
  final Logger log;
  LoggerHelper({required this.className}) : log = getLogger(className);

  void debugLog(dynamic message) {
    if (kDebugMode) {
      return log.d(message);
    }
  }

  void warningLog(dynamic message) {
    if (kDebugMode) {
      return log.w(message);
    }
  }

  void infoLog(dynamic message) {
    if (kDebugMode) {
      return log.i(message);
    }
  }

  void errorLog(dynamic message) {
    if (kDebugMode) {
      return log.e(message);
    }
  }
}
