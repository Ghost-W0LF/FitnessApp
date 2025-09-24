import 'package:community_alarm/base/base.dart';
import 'package:stacked/stacked.dart';

class BaseAppViewModel extends BaseViewModel with DialogHelperMixin {
  final _logger = LoggerHelper(className: "BaseAppViewModel");

  debugPrintX(String message) {
    _logger.debugLog(message);
  }

  debugErrorPrintX(String message) {
    _logger.errorLog(message);
  }

  debugWarningPrintX(String message) {
    _logger.warningLog(message);
  }

  debugInfoPrintX(String message) {
    _logger.infoLog(message);
  }

  /// Union class for handling loading, error and success states in initial
  /// api call.
  ///
  /// This is only used for initial api call, which can be used to show shimmer
  /// loading
  ///
  /// Example use:
  ///
  /// ```dart
  ///  status.when(
  ///   data: () => _buildMainBody(viewModel),
  ///   loading: () => const SignUpLoadingWidget(),
  ///   error: (error) => BaseErrorWidget(
  ///     error: "Something went wrong",
  ///     onRetryTap: () => viewModel.getSignupInitDataApi(initApiCall: false),
  ///   ),
  /// )
  /// ```
  Status status = const Status.loading();
  setStatus(Status status) {
    this.status = status;
    notifyListeners();
  }
}
